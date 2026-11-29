<?php

namespace Database\Seeders;

use App\Models\JadwalShift;
use App\Models\LokasiPerusahaan;
use App\Models\ProfilPengguna;
use App\Models\Shift;
use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // Ganti dengan koordinat kantor aslimu (klik kanan di Google Maps untuk menyalin koordinat)
        $lokasi = LokasiPerusahaan::create([
            'nama_lokasi' => 'Kantor Pusat',
            'lintang' => -6.2088000,
            'garis_bujur' => 106.8456000,
            'radius_meter' => 100,
        ]);

        $pagi = Shift::create([
            'nama_shift' => 'Pagi',
            'jam_masuk' => '08:00:00',
            'jam_keluar' => '16:00:00',
            'toleransi_menit' => 15,
        ]);

        Shift::create([
            'nama_shift' => 'Siang',
            'jam_masuk' => '13:00:00',
            'jam_keluar' => '21:00:00',
            'toleransi_menit' => 15,
        ]);

        $daftar = [
            ['admin', 'superuser', 'Super Admin', 'Administrator', 'IT'],
            ['budi', 'member', 'Budi Santoso', 'Staf Operasional', 'Operasional'],
            ['siti', 'member', 'Siti Aminah', 'Staf Keuangan', 'Keuangan'],
            ['andi', 'member', 'Andi Pratama', 'Staf Pemasaran', 'Pemasaran'],
        ];

        foreach ($daftar as [$username, $peran, $namaLengkap, $jobdesk, $departemen]) {
            $user = User::create([
                'nama_pengguna' => $username,
                'peran' => $peran,
                'kata_sandi' => 'password123',
                'lokasi_id' => $lokasi->lokasi_id,
            ]);

            ProfilPengguna::create([
                'user_id' => $user->user_id,
                'nama_lengkap' => $namaLengkap,
                'tanggal_efektif_kerja' => '2026-01-01',
                'jobdesk' => $jobdesk,
                'departemen' => $departemen,
            ]);

            if ($peran === 'member') {
                // Shift Pagi selama 30 hari mulai hari ini (semua hari, hanya untuk tes)
                for ($i = 0; $i < 30; $i++) {
                    JadwalShift::create([
                        'shift_id' => $pagi->shift_id,
                        'pengguna_id' => $user->user_id,
                        'tanggal' => now()->addDays($i)->toDateString(),
                    ]);
                }
            }
        }
    }
}