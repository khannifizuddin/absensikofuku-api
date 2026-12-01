<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ProfilPengguna;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;

class AuthController extends Controller
{
    public function login(Request $request): JsonResponse
    {
        $data = $request->validate([
            'username' => ['required', 'string'],
            'password' => ['required', 'string'],
        ]);

        $user = User::where('nama_pengguna', $data['username'])->first();

        if (! $user || ! Hash::check($data['password'], $user->kata_sandi)) {
            return response()->json(['message' => 'Username atau password salah.'], 401);
        }

        if (($user->status ?? 'aktif') !== 'aktif') {
            return response()->json([
                'message' => 'Akun Anda sedang nonaktif. Silakan hubungi admin.',
            ], 403);
        }

        return response()->json([
            'token' => $user->createToken('mobile')->plainTextToken,
            'user' => $this->payload($user),
        ]);
    }

    public function me(Request $request): JsonResponse
    {
        return response()->json([
            'success' => true,
            'data' => $this->payload($request->user()),
        ]);
    }

    public function logout(Request $request): JsonResponse
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json(['message' => 'Berhasil logout.']);
    }

    private function payload(User $user): array
    {
        $user->loadMissing('profil', 'lokasi');
        $role = $user->peran ?? $user->role ?? 'karyawan';

        return [
            'id' => $user->getKey(),
            'nama_pengguna' => $user->nama_pengguna,
            'status' => $user->status ?? 'aktif',
            'email' => $user->email,
            'peran' => $role,
            'role' => $role,
            'departemen' => $user->profil?->departemen,
            'foto_profil' => $user->profil?->foto_profil,
            'profil' => $user->profil,
            'lokasi' => $user->lokasi,
        ];
    }

    public function ubahPassword(Request $request): JsonResponse
    {
        $request->validate([
            'password_lama' => 'required|string',
            'password_baru' => 'required|string|min:6|confirmed',
        ]);

        $user = $request->user();

        if (! Hash::check($request->password_lama, $user->kata_sandi ?? $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Password lama tidak sesuai.',
            ], 422);
        }

        if (isset($user->kata_sandi)) {
            $user->kata_sandi = Hash::make($request->password_baru);
        } else {
            $user->password = Hash::make($request->password_baru);
        }
        $user->save();

        return response()->json([
            'success' => true,
            'message' => 'Password berhasil diperbarui.',
        ]);
    }

    public function updateFoto(Request $request): JsonResponse
    {
        $request->validate([
            'foto' => 'required|file|mimes:jpg,jpeg,png,webp|max:2048',
        ]);

        try {
            $user = $request->user();
            $userId = $user->getKey();
            $profil = ProfilPengguna::where('user_id', $userId)->first();

            if ($profil && $profil->foto_profil) {
                Storage::disk('public')->delete($profil->foto_profil);
            }

            $path = $request->file('foto')->store('profil', 'public');

            ProfilPengguna::updateOrCreate(
                ['user_id' => $userId],
                ['foto_profil' => $path]
            );

            return response()->json([
                'success' => true,
                'message' => 'Foto profil berhasil diperbarui!',
                'data' => $this->payload($user->fresh()),
            ]);
        } catch (\Throwable $e) {
            return response()->json([
                'success' => false,
                'message' => $e->getMessage(),
            ], 500);
        }
    }
}