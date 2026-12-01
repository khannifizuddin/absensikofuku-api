<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Absensi;
use App\Models\Izin;
use App\Models\JadwalShift;
use App\Models\LokasiPerusahaan;
use App\Models\ProfilPengguna;
use App\Models\Shift;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class AdminController extends Controller
{
    // =========================================================================
    // 1. PERSETUJUAN IZIN KARYAWAN
    // =========================================================================

    /**
     * GET /api/admin/izin
     */
    public function daftarIzin(Request $request): JsonResponse
    {
        $perPage = min(max((int) $request->query('per_page', 15), 1), 50);

        $query = Izin::with([
            'pengguna:user_id,nama_pengguna,lokasi_id',
            'pengguna.profil:user_id,nama_lengkap,departemen,jobdesk',
            'penyetuju:user_id,nama_pengguna',
        ])->orderByDesc('created_at');

        if ($request->filled('status')) {
            $query->where('status', $request->query('status'));
        }

        return response()->json([
            'message' => 'Daftar pengajuan izin karyawan berhasil diambil.',
            'data' => $query->paginate($perPage),
        ]);
    }

    /**
     * PATCH /api/admin/izin/{izin}/status
     */
    public function prosesIzin(Request $request, Izin $izin): JsonResponse
    {
        $data = $request->validate([
            'status' => ['required', 'in:disetujui,ditolak'],
        ]);

        if ($izin->status !== 'menunggu') {
            return response()->json([
                'message' => 'Pengajuan izin ini sudah diproses sebelumnya.',
            ], 422);
        }

        $izin->update([
            'status' => $data['status'],
            'disetujui_oleh' => $request->user()->user_id,
        ]);

        $izin->load(['pengguna.profil', 'penyetuju:user_id,nama_pengguna']);

        return response()->json([
            'message' => "Pengajuan izin berhasil {$data['status']}.",
            'data' => $izin,
        ]);
    }

    // =========================================================================
    // 2. REKAP & MONITORING ABSENSI SELURUH KARYAWAN
    // =========================================================================

    /**
     * GET /api/admin/absensi
     */
    public function rekapAbsensi(Request $request): JsonResponse
    {
        $perPage = min(max((int) $request->query('per_page', 20), 1), 100);

        $query = Absensi::with([
            'pengguna:user_id,nama_pengguna,lokasi_id',
            'pengguna.profil:user_id,nama_lengkap,departemen',
            'jadwal.shift',
        ])->orderByDesc('tanggal')->orderByDesc('jam_masuk');

        if ($request->filled('tanggal')) {
            $query->whereDate('tanggal', $request->query('tanggal'));
        }

        if ($request->filled('pengguna_id')) {
            $query->where('pengguna_id', (int) $request->query('pengguna_id'));
        }

        if ($request->filled('status_kehadiran')) {
            $query->where('status_kehadiran', $request->query('status_kehadiran'));
        }

        return response()->json([
            'message' => 'Rekap absensi berhasil diambil.',
            'data' => $query->paginate($perPage),
        ]);
    }

    /**
     * POST /api/admin/absensi
     */
    public function simpanAbsenManual(Request $request): JsonResponse
    {
        $data = $request->validate([
            'pengguna_id' => ['required', 'exists:pengguna,user_id'],
            'shift_id' => ['nullable', 'exists:shift,shift_id'],
            'tanggal' => ['required', 'date', 'date_format:Y-m-d'],
            'jenis' => ['nullable', 'in:masuk,pulang'],
            'jam' => ['nullable', 'string', 'max:20'],
            'jam_masuk' => ['nullable', 'string', 'max:20'],
            'jam_keluar' => ['nullable', 'string', 'max:20'],
            'status_kehadiran' => ['nullable', 'string', 'max:50'],
            'keterangan' => ['nullable', 'string', 'max:255'],
        ]);

        $absensi = DB::transaction(function () use ($data) {
            $jadwal = null;
            if (!empty($data['shift_id'])) {
                $jadwal = JadwalShift::updateOrCreate(
                    [
                        'pengguna_id' => $data['pengguna_id'],
                        'tanggal' => $data['tanggal'],
                    ],
                    [
                        'shift_id' => $data['shift_id'],
                    ]
                );
            } else {
                $jadwal = JadwalShift::where('pengguna_id', $data['pengguna_id'])
                    ->whereDate('tanggal', $data['tanggal'])
                    ->first();
            }

            $jenis = strtolower($data['jenis'] ?? 'masuk');
            $rawJam = $data['jam']
                ?? ($jenis === 'pulang'
                    ? ($data['jam_keluar'] ?? null)
                    : ($data['jam_masuk'] ?? null));

            $jamFormatted = null;
            if (!empty($rawJam)) {
                $trimmed = trim((string) $rawJam);
                if (preg_match('/^(\d{1,2}):(\d{2})(?::(\d{2}))?$/', $trimmed, $m)) {
                    $hh = str_pad($m[1], 2, '0', STR_PAD_LEFT);
                    $mm = str_pad($m[2], 2, '0', STR_PAD_LEFT);
                    $ss = isset($m[3]) ? str_pad($m[3], 2, '0', STR_PAD_LEFT) : '00';
                    $jamFormatted = "{$hh}:{$mm}:{$ss}";
                }
            }

            $absensi = Absensi::firstOrNew([
                'pengguna_id' => $data['pengguna_id'],
                'tanggal' => $data['tanggal'],
            ]);

            if ($jadwal) {
                $jadwalPk = $jadwal->getKey();
                if ($jadwalPk !== null) {
                    $absensi->jadwal_id = $jadwalPk;
                }
            }

            if ($jenis === 'pulang') {
                if ($jamFormatted !== null) {
                    $absensi->jam_keluar = $jamFormatted;
                }
            } else {
                if ($jamFormatted !== null) {
                    $absensi->jam_masuk = $jamFormatted;
                }
                if (!empty($data['status_kehadiran'])) {
                    $absensi->status_kehadiran = $data['status_kehadiran'];
                }
            }

            if (array_key_exists('keterangan', $data) && $data['keterangan'] !== null) {
                $absensi->keterangan = $data['keterangan'];
            }

            $absensi->save();

            return $absensi;
        });

        $absensi->load([
            'pengguna:user_id,nama_pengguna,lokasi_id',
            'pengguna.profil:user_id,nama_lengkap,departemen',
            'jadwal.shift',
        ]);

        return response()->json([
            'message' => 'Absensi manual berhasil disimpan.',
            'data' => $absensi,
        ], 201);
    }

    // =========================================================================
    // 3. MANAJEMEN LOKASI PERUSAHAAN
    // =========================================================================

    public function daftarLokasi(): JsonResponse
    {
        return response()->json([
            'message' => 'Daftar lokasi berhasil diambil.',
            'data' => LokasiPerusahaan::orderBy('nama_lokasi')->get(),
        ]);
    }

    public function simpanLokasi(Request $request): JsonResponse
    {
        $data = $request->validate([
            'nama_lokasi' => ['required', 'string', 'max:150'],
            'lintang' => ['required', 'numeric', 'between:-90,90'],
            'garis_bujur' => ['required', 'numeric', 'between:-180,180'],
            'radius_meter' => ['required', 'integer', 'min:10', 'max:5000'],
        ]);

        $lokasi = LokasiPerusahaan::create($data);

        return response()->json([
            'message' => 'Lokasi perusahaan berhasil ditambahkan.',
            'data' => $lokasi,
        ], 201);
    }

    public function ubahLokasi(Request $request, LokasiPerusahaan $lokasi): JsonResponse
    {
        $data = $request->validate([
            'nama_lokasi' => ['sometimes', 'required', 'string', 'max:150'],
            'lintang' => ['sometimes', 'required', 'numeric', 'between:-90,90'],
            'garis_bujur' => ['sometimes', 'required', 'numeric', 'between:-180,180'],
            'radius_meter' => ['sometimes', 'required', 'integer', 'min:10', 'max:5000'],
        ]);

        $lokasi->update($data);

        return response()->json([
            'message' => 'Lokasi perusahaan berhasil diperbarui.',
            'data' => $lokasi,
        ]);
    }

    public function hapusLokasi(LokasiPerusahaan $lokasi): JsonResponse
    {
        $lokasi->delete();

        return response()->json([
            'message' => 'Lokasi perusahaan berhasil dihapus.',
        ]);
    }

    // =========================================================================
    // 4. MANAJEMEN MASTER SHIFT
    // =========================================================================

    public function daftarShift(): JsonResponse
    {
        return response()->json([
            'message' => 'Daftar shift berhasil diambil.',
            'data' => Shift::orderBy('jam_masuk')->get(),
        ]);
    }

    public function simpanShift(Request $request): JsonResponse
    {
        $data = $request->validate([
            'nama_shift' => ['required', 'string', 'max:100'],
            'jam_masuk' => ['required', 'date_format:H:i:s'],
            'jam_keluar' => ['required', 'date_format:H:i:s'],
            'toleransi_menit' => ['required', 'integer', 'min:0', 'max:180'],
        ]);

        $shift = Shift::create($data);

        return response()->json([
            'message' => 'Shift berhasil ditambahkan.',
            'data' => $shift,
        ], 201);
    }

    public function ubahShift(Request $request, Shift $shift): JsonResponse
    {
        $data = $request->validate([
            'nama_shift' => ['sometimes', 'required', 'string', 'max:100'],
            'jam_masuk' => ['sometimes', 'required', 'date_format:H:i:s'],
            'jam_keluar' => ['sometimes', 'required', 'date_format:H:i:s'],
            'toleransi_menit' => ['sometimes', 'required', 'integer', 'min:0', 'max:180'],
        ]);

        $shift->update($data);

        return response()->json([
            'message' => 'Shift berhasil diperbarui.',
            'data' => $shift,
        ]);
    }

    public function hapusShift(Shift $shift): JsonResponse
    {
        $shift->delete();

        return response()->json([
            'message' => 'Shift berhasil dihapus.',
        ]);
    }

    // =========================================================================
    // 5. MANAJEMEN JADWAL SHIFT KARYAWAN
    // =========================================================================

    public function daftarJadwal(Request $request): JsonResponse
    {
        $perPage = min(max((int) $request->query('per_page', 20), 1), 100);

        $query = JadwalShift::with([
            'shift',
            'pengguna:user_id,nama_pengguna',
            'pengguna.profil:user_id,nama_lengkap,departemen',
        ])->orderByDesc('tanggal');

        if ($request->filled('tanggal')) {
            $query->whereDate('tanggal', $request->query('tanggal'));
        }

        if ($request->filled('pengguna_id')) {
            $query->where('pengguna_id', (int) $request->query('pengguna_id'));
        }

        return response()->json([
            'message' => 'Daftar jadwal shift berhasil diambil.',
            'data' => $query->paginate($perPage),
        ]);
    }

    public function simpanJadwal(Request $request): JsonResponse
    {
        $data = $request->validate([
            'pengguna_id' => ['required', 'exists:pengguna,user_id'],
            'shift_id' => ['required', 'exists:shift,shift_id'],
            'tanggal' => ['required', 'date', 'date_format:Y-m-d'],
        ]);

        $jadwal = JadwalShift::updateOrCreate(
            [
                'pengguna_id' => $data['pengguna_id'],
                'tanggal' => $data['tanggal'],
            ],
            [
                'shift_id' => $data['shift_id'],
            ]
        );

        $jadwal->load(['shift', 'pengguna.profil']);

        return response()->json([
            'message' => 'Jadwal shift berhasil disimpan.',
            'data' => $jadwal,
        ], 201);
    }

    public function hapusJadwal(JadwalShift $jadwal): JsonResponse
    {
        $jadwal->delete();

        return response()->json([
            'message' => 'Jadwal shift berhasil dihapus.',
        ]);
    }

    // =========================================================================
    // 6. MANAJEMEN PENGGUNA & PROFIL KARYAWAN
    // =========================================================================

    public function daftarPengguna(Request $request): JsonResponse
    {
        $perPage = min(max((int) $request->query('per_page', 20), 1), 100);

        $pengguna = User::with(['profil', 'lokasi'])
            ->orderBy('user_id')
            ->paginate($perPage);

        return response()->json([
            'message' => 'Daftar pengguna berhasil diambil.',
            'data' => $pengguna,
        ]);
    }

    public function simpanPengguna(Request $request): JsonResponse
    {
        $data = $request->validate([
            'nama_pengguna' => ['required', 'string', 'max:100', 'unique:pengguna,nama_pengguna'],
            'kata_sandi' => ['required', 'string', 'min:6'],
            'peran' => ['required', 'string', 'max:50'],
            'status' => ['nullable', 'in:aktif,inaktif'],
            'lokasi_id' => ['nullable', 'exists:lokasi_perusahaan,lokasi_id'],
            'nama_lengkap' => ['required', 'string', 'max:150'],
            'tanggal_lahir' => ['nullable', 'date', 'date_format:Y-m-d'],
            'tanggal_efektif_kerja' => ['nullable', 'date', 'date_format:Y-m-d'],
            'jobdesk' => ['nullable', 'string', 'max:150'],
            'departemen' => ['nullable', 'string', 'max:150'],
        ]);

        $user = DB::transaction(function () use ($data) {
            $user = User::create([
                'nama_pengguna' => $data['nama_pengguna'],
                'kata_sandi' => $data['kata_sandi'],
                'peran' => $data['peran'],
                'status' => $data['status'] ?? 'aktif',
                'lokasi_id' => $data['lokasi_id'] ?? null,
            ]);

            ProfilPengguna::create([
                'user_id' => $user->user_id,
                'nama_lengkap' => $data['nama_lengkap'],
                'tanggal_lahir' => $data['tanggal_lahir'] ?? null,
                'tanggal_efektif_kerja' => $data['tanggal_efektif_kerja'] ?? null,
                'jobdesk' => $data['jobdesk'] ?? null,
                'departemen' => $data['departemen'] ?? null,
            ]);

            return $user;
        });

        $user->load(['profil', 'lokasi']);

        return response()->json([
            'message' => 'Pengguna baru berhasil dibuat.',
            'data' => $user,
        ], 201);
    }

    public function ubahPengguna(Request $request, User $pengguna): JsonResponse
    {
        $data = $request->validate([
            'nama_pengguna' => [
                'sometimes',
                'required',
                'string',
                'max:100',
                Rule::unique('pengguna', 'nama_pengguna')->ignore($pengguna->user_id, 'user_id'),
            ],
            'kata_sandi' => ['sometimes', 'nullable', 'string', 'min:6'],
            'peran' => ['sometimes', 'required', 'string', 'max:50'],
            'status' => ['sometimes', 'required', 'in:aktif,inaktif'],
            'lokasi_id' => ['sometimes', 'nullable', 'exists:lokasi_perusahaan,lokasi_id'],
            'nama_lengkap' => ['sometimes', 'required', 'string', 'max:150'],
            'tanggal_lahir' => ['sometimes', 'nullable', 'date', 'date_format:Y-m-d'],
            'tanggal_efektif_kerja' => ['sometimes', 'nullable', 'date', 'date_format:Y-m-d'],
            'jobdesk' => ['sometimes', 'nullable', 'string', 'max:150'],
            'departemen' => ['sometimes', 'nullable', 'string', 'max:150'],
        ]);

        DB::transaction(function () use ($pengguna, $data) {
            $userFields = array_intersect_key($data, array_flip(['nama_pengguna', 'peran', 'status', 'lokasi_id']));
            if (!empty($data['kata_sandi'])) {
                $userFields['kata_sandi'] = $data['kata_sandi'];
            }
            if (!empty($userFields)) {
                $pengguna->update($userFields);
            }

            $profilFields = array_intersect_key($data, array_flip([
                'nama_lengkap',
                'tanggal_lahir',
                'tanggal_efektif_kerja',
                'jobdesk',
                'departemen',
            ]));
            if (!empty($profilFields)) {
                ProfilPengguna::updateOrCreate(
                    ['user_id' => $pengguna->user_id],
                    $profilFields
                );
            }
        });

        $pengguna->load(['profil', 'lokasi']);

        return response()->json([
            'message' => 'Data pengguna berhasil diperbarui.',
            'data' => $pengguna,
        ]);
    }

    public function hapusPengguna(Request $request, User $pengguna): JsonResponse
    {
        if ((int) $pengguna->user_id === (int) $request->user()->user_id) {
            return response()->json([
                'message' => 'Anda tidak dapat menghapus akun Anda sendiri.',
            ], 422);
        }

        $pengguna->delete();

        return response()->json([
            'message' => 'Pengguna berhasil dihapus.',
        ]);
    }
}