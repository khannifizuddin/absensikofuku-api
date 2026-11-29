<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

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

        return response()->json([
            'token' => $user->createToken('mobile')->plainTextToken,
            'user' => $this->payload($user),
        ]);
    }

    public function me(Request $request): JsonResponse
    {
        return response()->json(['user' => $this->payload($request->user())]);
    }

    public function logout(Request $request): JsonResponse
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json(['message' => 'Berhasil logout.']);
    }

    private function payload(User $user): array
    {
        $user->loadMissing('profil', 'lokasi');

        return [
            'user_id' => $user->user_id,
            'nama_pengguna' => $user->nama_pengguna,
            'nama_lengkap' => $user->profil?->nama_lengkap,
            'peran' => $user->peran,
            'lokasi' => $user->lokasi,
        ];
    }
    public function ubahPassword(Request $request)
    {
        $request->validate([
            'password_lama' => 'required|string',
            'password_baru' => 'required|string|min:6|confirmed',
        ]);

        $user = $request->user();

        if (!Hash::check($request->password_lama, $user->kata_sandi ?? $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Password lama tidak sesuai.',
            ], 422);
        }

        // Sesuaikan kolom password di tabel pengguna Anda ('kata_sandi' atau 'password')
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
}