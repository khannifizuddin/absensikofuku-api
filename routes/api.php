<?php

use App\Http\Controllers\Api\AbsensiController;
use App\Http\Controllers\Api\AdminController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\IzinController;
use Illuminate\Support\Facades\Route;


Route::post('/login', [AuthController::class, 'login'])->middleware('throttle:10,1');

Route::get('/foto-profil/{filename}', function ($filename) {
    $path = storage_path('app/public/profil/' . basename($filename));
    if (!file_exists($path)) {
        abort(404);
    }
    return response()->file($path);
});

Route::middleware('auth:sanctum')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/me', [AuthController::class, 'me']);
    Route::post('/ubah-password', [\App\Http\Controllers\Api\AuthController::class, 'ubahPassword']);
    Route::get('/lokasi', [AbsensiController::class, 'lokasi']);
    Route::post('/me/foto', [AuthController::class, 'updateFoto']);

    // Endpoint Absensi Karyawan
    Route::prefix('absensi')->group(function () {
        Route::get('/hari-ini', [AbsensiController::class, 'hariIni']);
        Route::post('/masuk', [AbsensiController::class, 'masuk']);
        Route::post('/keluar', [AbsensiController::class, 'keluar']);
        Route::get('/riwayat', [AbsensiController::class, 'riwayat']);
        Route::get('/{absensi}/foto/{tipe}', [AbsensiController::class, 'foto'])
            ->whereIn('tipe', ['masuk', 'keluar']);
    });

    // Endpoint Pengajuan Izin Karyawan
    Route::prefix('izin')->group(function () {
        Route::get('/', [IzinController::class, 'index']);
        Route::post('/', [IzinController::class, 'store']);
        Route::get('/{izin}', [IzinController::class, 'show']);
        Route::get('/{izin}/lampiran', [IzinController::class, 'lampiran']);
        Route::delete('/{izin}', [IzinController::class, 'destroy']);
    });

    // Endpoint Admin (Khusus role:superuser)
    Route::middleware('role:superuser')->prefix('admin')->group(function () {
        // Persetujuan Izin
        Route::get('/izin', [AdminController::class, 'daftarIzin']);
        Route::patch('/izin/{izin}/status', [AdminController::class, 'prosesIzin']);

        // Rekap & Input Manual Absensi
        Route::get('/absensi', [AdminController::class, 'rekapAbsensi']);
        Route::post('/absensi', [AdminController::class, 'simpanAbsenManual']);

        // Master Lokasi Perusahaan
        Route::get('/lokasi', [AdminController::class, 'daftarLokasi']);
        Route::post('/lokasi', [AdminController::class, 'simpanLokasi']);
        Route::put('/lokasi/{lokasi}', [AdminController::class, 'ubahLokasi']);
        Route::delete('/lokasi/{lokasi}', [AdminController::class, 'hapusLokasi']);

        // Master Shift
        Route::get('/shift', [AdminController::class, 'daftarShift']);
        Route::post('/shift', [AdminController::class, 'simpanShift']);
        Route::put('/shift/{shift}', [AdminController::class, 'ubahShift']);
        Route::delete('/shift/{shift}', [AdminController::class, 'hapusShift']);

        // Jadwal Shift Karyawan
        Route::get('/jadwal-shift', [AdminController::class, 'daftarJadwal']);
        Route::post('/jadwal-shift', [AdminController::class, 'simpanJadwal']);
        Route::delete('/jadwal-shift/{jadwal}', [AdminController::class, 'hapusJadwal']);

        // Manajemen Pengguna & Profil
        Route::get('/pengguna', [AdminController::class, 'daftarPengguna']);
        Route::post('/pengguna', [AdminController::class, 'simpanPengguna']);
        Route::put('/pengguna/{pengguna}', [AdminController::class, 'ubahPengguna']);
        Route::delete('/pengguna/{pengguna}', [AdminController::class, 'hapusPengguna']);
    });
});