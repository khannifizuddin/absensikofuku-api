<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Izin;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Symfony\Component\HttpFoundation\StreamedResponse;

class IzinController extends Controller
{
    private const BATAS_LAMPIRAN_KB = 5120; // Maksimal 5 MB

    /**
     * GET /api/izin
     * Menampilkan daftar pengajuan izin milik pengguna yang sedang login.
     */
    public function index(Request $request): JsonResponse
    {
        $perPage = min(max((int) $request->query('per_page', 15), 1), 50);

        $query = Izin::with('penyetuju:user_id,nama_pengguna')
            ->where('pengguna_id', $request->user()->user_id)
            ->orderByDesc('created_at');

        if ($request->filled('status')) {
            $query->where('status', $request->query('status'));
        }

        $paginator = $query->paginate($perPage);
        $paginator->getCollection()->transform(
            fn (Izin $izin) => $this->formatIzin($izin)
        );

        return response()->json([
            'message' => 'Daftar pengajuan izin berhasil diambil.',
            'data' => $paginator,
        ]);
    }

    /**
     * POST /api/izin
     * Mengajukan permohonan izin / cuti / sakit / dinas luar.
     */
    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'jenis_izin' => ['required', 'in:cuti,sakit,dinas_luar'],
            'tgl_mulai' => ['required', 'date', 'date_format:Y-m-d'],
            'tgl_selesai' => ['required', 'date', 'date_format:Y-m-d', 'after_or_equal:tgl_mulai'],
            'alasan' => ['required', 'string', 'max:1000'],
            'file_lampiran' => [
                'nullable',
                'file',
                'mimes:jpg,jpeg,png,pdf',
                'max:' . self::BATAS_LAMPIRAN_KB,
            ],
        ]);

        $user = $request->user();

        // Cegah pengajuan ganda yang rentang tanggalnya bertabrakan (selain yang ditolak)
        $bentrok = Izin::where('pengguna_id', $user->user_id)
            ->whereIn('status', ['menunggu', 'disetujui'])
            ->where(function ($q) use ($data) {
                $q->whereBetween('tgl_mulai', [$data['tgl_mulai'], $data['tgl_selesai']])
                    ->orWhereBetween('tgl_selesai', [$data['tgl_mulai'], $data['tgl_selesai']])
                    ->orWhere(function ($q2) use ($data) {
                        $q2->where('tgl_mulai', '<=', $data['tgl_mulai'])
                            ->where('tgl_selesai', '>=', $data['tgl_selesai']);
                    });
            })
            ->exists();

        if ($bentrok) {
            return response()->json([
                'message' => 'Anda sudah memiliki pengajuan izin yang aktif pada rentang tanggal tersebut.',
            ], 422);
        }

        $lampiranPath = null;
        if ($request->hasFile('file_lampiran')) {
            $lampiranPath = $request->file('file_lampiran')->store('izin/lampiran', 'public');
        }

        try {
            $izin = Izin::create([
                'pengguna_id' => $user->user_id,
                'jenis_izin' => $data['jenis_izin'],
                'tgl_mulai' => $data['tgl_mulai'],
                'tgl_selesai' => $data['tgl_selesai'],
                'alasan' => $data['alasan'],
                'file_lampiran' => $lampiranPath,
                'status' => 'menunggu',
            ]);
        } catch (\Throwable $e) {
            if ($lampiranPath) {
                Storage::disk('public')->delete($lampiranPath);
            }
            throw $e;
        }

        return response()->json([
            'message' => 'Pengajuan izin berhasil dikirim.',
            'data' => $this->formatIzin($izin),
        ], 201);
    }

    /**
     * GET /api/izin/{izin}
     * Detail satu pengajuan izin.
     */
    public function show(Request $request, Izin $izin): JsonResponse
    {
        $user = $request->user();

        if (!$user->isSuperuser() && (int) $izin->pengguna_id !== (int) $user->user_id) {
            return response()->json([
                'message' => 'Anda tidak memiliki akses ke data izin ini.',
            ], 403);
        }

        $izin->load(['pengguna.profil', 'penyetuju:user_id,nama_pengguna']);

        return response()->json([
            'message' => 'Detail izin berhasil diambil.',
            'data' => $this->formatIzin($izin),
        ]);
    }

    /**
     * GET /api/izin/{izin}/lampiran
     * Mengunduh/menampilkan file lampiran surat izin secara aman.
     */
    public function lampiran(Request $request, Izin $izin): StreamedResponse|JsonResponse
    {
        $user = $request->user();

        if (!$user->isSuperuser() && (int) $izin->pengguna_id !== (int) $user->user_id) {
            return response()->json([
                'message' => 'Anda tidak memiliki akses ke lampiran izin ini.',
            ], 403);
        }

        if (!$izin->file_lampiran || !Storage::disk('public')->exists($izin->file_lampiran)) {
            return response()->json([
                'message' => 'File lampiran tidak ditemukan.',
            ], 404);
        }

        return Storage::disk('public')->response($izin->file_lampiran);
    }

    /**
     * DELETE /api/izin/{izin}
     * Membatalkan pengajuan izin selama statusnya masih 'menunggu'.
     */
    public function destroy(Request $request, Izin $izin): JsonResponse
    {
        if ((int) $izin->pengguna_id !== (int) $request->user()->user_id) {
            return response()->json([
                'message' => 'Anda tidak memiliki akses untuk membatalkan izin ini.',
            ], 403);
        }

        if ($izin->status !== 'menunggu') {
            return response()->json([
                'message' => 'Pengajuan izin yang sudah diproses tidak dapat dibatalkan.',
            ], 422);
        }

        if ($izin->file_lampiran) {
            Storage::disk('public')->delete($izin->file_lampiran);
        }

        $izin->delete();

        return response()->json([
            'message' => 'Pengajuan izin berhasil dibatalkan.',
        ]);
    }

    private function formatIzin(Izin $izin): array
    {
        return [
            'izin_id' => $izin->izin_id,
            'pengguna_id' => $izin->pengguna_id,
            'jenis_izin' => $izin->jenis_izin,
            'tgl_mulai' => $izin->tgl_mulai?->format('Y-m-d'),
            'tgl_selesai' => $izin->tgl_selesai?->format('Y-m-d'),
            'alasan' => $izin->alasan,
            'lampiran_url' => $izin->file_lampiran
                ? url("/api/izin/{$izin->izin_id}/lampiran")
                : null,
            'status' => $izin->status,
            'disetujui_oleh' => $izin->relationLoaded('penyetuju') && $izin->penyetuju
                ? [
                    'user_id' => $izin->penyetuju->user_id,
                    'nama_pengguna' => $izin->penyetuju->nama_pengguna,
                ]
                : null,
            'created_at' => $izin->created_at?->toISOString(),
        ];
    }
}