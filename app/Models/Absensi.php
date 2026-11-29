<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Absensi extends Model
{
    protected $table = 'absensi';
    protected $primaryKey = 'absensi_id';

    protected $fillable = [
    'jadwal_id', 'pengguna_id', 'tanggal', 'jam_masuk', 'jam_keluar',
    'lat_masuk', 'lat_keluar', 'long_masuk', 'long_keluar',
    'foto_masuk', 'foto_keluar', 'status_kehadiran', 'is_suspicious',
    ];

    protected function casts(): array
    {
        return [
            'tanggal' => 'date:Y-m-d',
            'is_suspicious' => 'boolean',
        ];
    }

    public function pengguna()
    {
        return $this->belongsTo(User::class, 'pengguna_id', 'user_id');
    }

    public function jadwal()
    {
    return $this->belongsTo(JadwalShift::class, 'jadwal_id', 'jadwal_id');
}
}