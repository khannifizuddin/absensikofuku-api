<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Absensi;
use App\Models\JadwalShift;
use App\Services\GeoService;
use Carbon\Carbon;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\ValidationException;
use Symfony\Component\HttpFoundation\StreamedResponse;

class AbsensiController extends Controller
{
    private const BATAS_FOTO_KB = 5120; // Maksimal 5 MB

    public function __construct(private readonly GeoService $geoService)
    {
    }

    /**
     * GET /api/lokasi
     * Mengambil data lokasi kerja pengguna yang sedang login.
     */
    public function lokasi(Request $request): JsonResponse
    {
        $lokasi = $request->user()->lokasi;

        if (!$lokasi) {
            return response()->json([
                'message' => 'Lokasi kerja belum ditentukan untuk akun ini.',
            ], 404);
        }

        return response()->json([
            'message' => 'Data lokasi kerja berhasil diambil.',
            'data' => [
                'lokasi_id' => $lokasi->lokasi_id,
                'nama_lokasi' => $lokasi->nama_lokasi,
                'lintang' => $lokasi->lintang,
                'garis_bujur' => $lokasi->garis_bujur,
                'radius_meter' => $lokasi->radius_meter,
            ],
        ]);
    }

    /**
     * GET /api/absensi/hari-ini
     * Mengecek jadwal shift & status absensi hari ini.
     */
    public function hariIni(Request $request): JsonResponse
    {
        $user = $request->user();
        $waktu = now(config('app.timezone', 'Asia/Jakarta'));
        $tanggal = $waktu->toDateString();

        $jadwal = JadwalShift::with('shift')
            ->where('pengguna_id', $user->user_id)
            ->whereDate('tanggal', $tanggal)
            ->first();

        $absensi = Absensi::where('pengguna_id', $user->user_id)
            ->whereDate('tanggal', $tanggal)
            ->first();

        $bisaMasuk = $jadwal !== null && $absensi === null;
        $bisaKeluar = $absensi !== null
            && $absensi->jam_masuk !== null
            && $absensi->jam_keluar === null;

        return response()->json([
            'message' => 'Status absensi hari ini berhasil diambil.',
            'data' => [
                'tanggal' => $tanggal,
                'jadwal' => $jadwal ? [
                    'jadwal_id' => $jadwal->jadwal_id,
                    'tanggal' => $tanggal,
                    'shift' => $jadwal->shift ? [
                        'shift_id' => $jadwal->shift->shift_id,
                        'nama_shift' => $jadwal->shift->nama_shift,
                        'jam_masuk' => $jadwal->shift->jam_masuk,
                        'jam_keluar' => $jadwal->shift->jam_keluar,
                        'toleransi_menit' => $jadwal->shift->toleransi_menit,
                    ] : null,
                ] : null,
                'absensi' => $absensi ? $this->formatAbsensi($absensi) : null,
                'bisa_masuk' => $bisaMasuk,
                'bisa_keluar' => $bisaKeluar,
            ],
        ]);
    }

    /**
     * POST /api/absensi/masuk
     * Mencatat absensi masuk berdasarkan jadwal shift & radius lokasi.
     */
    public function masuk(Request $request): JsonResponse
    {
        $data = $request->validate([
            'latitude' => ['required', 'numeric', 'between:-90,90'],
            'longitude' => ['required', 'numeric', 'between:-180,180'],
            'foto' => [
                'required',
                'image',
                'mimes:jpg,jpeg,png',
                'max:' . self::BATAS_FOTO_KB,
            ],
        ]);

        $user = $request->user();
        $lokasi = $user->lokasi;

        if (!$lokasi) {
            return response()->json([
                'message' => 'Lokasi kerja pengguna belum ditentukan.',
            ], 422);
        }

        // Validasi radius GPS menggunakan GeoService
        $hasilRadius = $this->geoService->cekRadius(
            (float) $data['latitude'],
            (float) $data['longitude'],
            (float) $lokasi->lintang,
            (float) $lokasi->garis_bujur,
            (int) $lokasi->radius_meter
        );

        if (!$hasilRadius['dalam_radius']) {
            return response()->json([
                'message' => 'Anda berada di luar radius absensi.',
                'jarak_meter' => $hasilRadius['jarak_meter'],
                'radius_maksimal' => $lokasi->radius_meter,
            ], 422);
        }

        $timezone = config('app.timezone', 'Asia/Jakarta');
        $waktu = now($timezone);
        $tanggal = $waktu->toDateString();

        // Cek jadwal shift pengguna hari ini
        $jadwal = JadwalShift::with('shift')
            ->where('pengguna_id', $user->user_id)
            ->whereDate('tanggal', $tanggal)
            ->first();

        if (!$jadwal || !$jadwal->shift) {
            return response()->json([
                'message' => 'Anda tidak memiliki jadwal shift hari ini.',
            ], 422);
        }

        // Hitung status hadir / terlambat berdasarkan jam_masuk shift + toleransi_menit
        $batasMasuk = Carbon::parse($tanggal . ' ' . $jadwal->shift->jam_masuk, $timezone)
            ->addMinutes((int) $jadwal->shift->toleransi_menit);

        $statusKehadiran = $waktu->greaterThan($batasMasuk) ? 'terlambat' : 'hadir';
        $jamMasuk = $waktu->format('H:i:s');

        $fotoPath = $request->file('foto')->store('absensi/masuk', 'public');

        try {
            $absensi = DB::transaction(function () use (
                $user,
                $jadwal,
                $data,
                $tanggal,
                $jamMasuk,
                $statusKehadiran,
                $fotoPath
            ) {
                $user->newQuery()
                    ->whereKey($user->getKey())
                    ->lockForUpdate()
                    ->first();

                $sudahAbsen = Absensi::where('pengguna_id', $user->user_id)
                    ->whereDate('tanggal', $tanggal)
                    ->exists();

                if ($sudahAbsen) {
                    throw ValidationException::withMessages([
                        'absensi' => ['Anda sudah melakukan absensi masuk hari ini.'],
                    ]);
                }

                return Absensi::create([
                    'jadwal_id' => $jadwal->jadwal_id,
                    'pengguna_id' => $user->user_id,
                    'tanggal' => $tanggal,
                    'jam_masuk' => $jamMasuk,
                    'lat_masuk' => $data['latitude'],
                    'long_masuk' => $data['longitude'],
                    'foto_masuk' => $fotoPath,
                    'status_kehadiran' => $statusKehadiran,
                    'is_suspicious' => false,
                ]);
            });
        } catch (\Throwable $e) {
            Storage::disk('public')->delete($fotoPath);
            throw $e;
        }

        return response()->json([
            'message' => 'Absensi masuk berhasil.',
            'data' => [
                'absensi' => $this->formatAbsensi($absensi),
                'jarak_meter' => $hasilRadius['jarak_meter'],
            ],
        ], 201);
    }

    /**
     * POST /api/absensi/keluar
     * Mencatat absensi pulang.
     */
    public function keluar(Request $request): JsonResponse
    {
        $data = $request->validate([
            'latitude' => ['required', 'numeric', 'between:-90,90'],
            'longitude' => ['required', 'numeric', 'between:-180,180'],
            'foto' => [
                'required',
                'image',
                'mimes:jpg,jpeg,png',
                'max:' . self::BATAS_FOTO_KB,
            ],
        ]);

        $user = $request->user();
        $lokasi = $user->lokasi;

        if (!$lokasi) {
            return response()->json([
                'message' => 'Lokasi kerja pengguna belum ditentukan.',
            ], 422);
        }

        $hasilRadius = $this->geoService->cekRadius(
            (float) $data['latitude'],
            (float) $data['longitude'],
            (float) $lokasi->lintang,
            (float) $lokasi->garis_bujur,
            (int) $lokasi->radius_meter
        );

        if (!$hasilRadius['dalam_radius']) {
            return response()->json([
                'message' => 'Anda berada di luar radius absensi.',
                'jarak_meter' => $hasilRadius['jarak_meter'],
                'radius_maksimal' => $lokasi->radius_meter,
            ], 422);
        }

        $waktu = now(config('app.timezone', 'Asia/Jakarta'));
        $tanggal = $waktu->toDateString();
        $jamKeluar = $waktu->format('H:i:s');

        $fotoPath = $request->file('foto')->store('absensi/keluar', 'public');

        try {
            $absensi = DB::transaction(function () use (
                $user,
                $data,
                $tanggal,
                $jamKeluar,
                $fotoPath
            ) {
                $user->newQuery()
                    ->whereKey($user->getKey())
                    ->lockForUpdate()
                    ->first();

                $absensi = Absensi::where('pengguna_id', $user->user_id)
                    ->whereDate('tanggal', $tanggal)
                    ->lockForUpdate()
                    ->first();

                if (!$absensi || !$absensi->jam_masuk) {
                    throw ValidationException::withMessages([
                        'absensi' => ['Anda belum melakukan absensi masuk hari ini.'],
                    ]);
                }

                if ($absensi->jam_keluar) {
                    throw ValidationException::withMessages([
                        'absensi' => ['Anda sudah melakukan absensi pulang hari ini.'],
                    ]);
                }

                $absensi->update([
                    'jam_keluar' => $jamKeluar,
                    'lat_keluar' => $data['latitude'],
                    'long_keluar' => $data['longitude'],
                    'foto_keluar' => $fotoPath,
                ]);

                return $absensi;
            });
        } catch (\Throwable $e) {
            Storage::disk('public')->delete($fotoPath);
            throw $e;
        }

        return response()->json([
            'message' => 'Absensi pulang berhasil.',
            'data' => [
                'absensi' => $this->formatAbsensi($absensi),
                'jarak_meter' => $hasilRadius['jarak_meter'],
            ],
        ]);
    }

    /**
     * GET /api/absensi/riwayat
     * Menampilkan daftar riwayat absensi pengguna.
     */
    public function riwayat(Request $request): JsonResponse
    {
        $perPage = min(max((int) $request->query('per_page', 15), 1), 50);

        $paginator = Absensi::with('jadwal.shift')
            ->where('pengguna_id', $request->user()->user_id)
            ->orderByDesc('tanggal')
            ->paginate($perPage);

        $paginator->getCollection()->transform(
            fn (Absensi $item) => $this->formatAbsensi($item)
        );

        return response()->json([
            'message' => 'Riwayat absensi berhasil diambil.',
            'data' => $paginator,
        ]);
    }

    /**
     * GET /api/absensi/{absensi}/foto/{tipe}
     * Mengambil file foto absensi (masuk / keluar) secara aman.
     */
    public function foto(Request $request, Absensi $absensi, string $tipe): StreamedResponse|JsonResponse
    {
        $user = $request->user();

        if (!$user->isSuperuser() && (int) $absensi->pengguna_id !== (int) $user->user_id) {
            return response()->json([
                'message' => 'Anda tidak memiliki akses ke foto absensi ini.',
            ], 403);
        }

        $path = $tipe === 'masuk' ? $absensi->foto_masuk : $absensi->foto_keluar;

        if (!$path || !Storage::disk('public')->exists($path)) {
            return response()->json([
                'message' => 'File foto tidak ditemukan.',
            ], 404);
        }

        return Storage::disk('public')->response($path);
    }

    /**
     * Helper format respons data absensi.
     */
    private function formatAbsensi(Absensi $absensi): array
    {
        return [
            'absensi_id' => $absensi->absensi_id,
            'jadwal_id' => $absensi->jadwal_id,
            'tanggal' => $absensi->tanggal?->format('Y-m-d'),
            'jam_masuk' => $absensi->jam_masuk,
            'jam_keluar' => $absensi->jam_keluar,
            'lat_masuk' => $absensi->lat_masuk,
            'long_masuk' => $absensi->long_masuk,
            'lat_keluar' => $absensi->lat_keluar,
            'long_keluar' => $absensi->long_keluar,
            'foto_masuk_url' => $absensi->foto_masuk
                ? url("/api/absensi/{$absensi->absensi_id}/foto/masuk")
                : null,
            'foto_keluar_url' => $absensi->foto_keluar
                ? url("/api/absensi/{$absensi->absensi_id}/foto/keluar")
                : null,
            'status_kehadiran' => $absensi->status_kehadiran,
            'is_suspicious' => $absensi->is_suspicious,
            'shift' => $absensi->relationLoaded('jadwal') && $absensi->jadwal?->shift
                ? [
                    'nama_shift' => $absensi->jadwal->shift->nama_shift,
                    'jam_masuk' => $absensi->jadwal->shift->jam_masuk,
                    'jam_keluar' => $absensi->jadwal->shift->jam_keluar,
                ]
                : null,
        ];
    }
}