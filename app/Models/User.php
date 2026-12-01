<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, Notifiable;

    protected $table = 'pengguna';
    protected $primaryKey = 'user_id';

    protected $fillable = [
        'nama_pengguna',
        'peran',
        'status',
        'kata_sandi',
        'lokasi_id',
        'last_login_at',
    ];

    protected $hidden = ['kata_sandi'];

    protected $appends = ['terakhir_login'];

    protected function casts(): array
    {
        return [
            'kata_sandi' => 'hashed',
            'last_login_at' => 'datetime',
        ];
    }

    public function getTerakhirLoginAttribute(): ?string
    {
        return $this->last_login_at
            ? $this->last_login_at->timezone('Asia/Jakarta')->format('d M Y, H:i')
            : null;
    }

    public function getAuthPassword()
    {
        return $this->kata_sandi;
    }

    public function isSuperuser(): bool
    {
        return $this->peran === 'superuser';
    }

    public function profil()
    {
        return $this->hasOne(ProfilPengguna::class, 'user_id', 'user_id');
    }

    public function lokasi()
    {
        return $this->belongsTo(LokasiPerusahaan::class, 'lokasi_id', 'lokasi_id');
    }

    public function absensi()
    {
        return $this->hasMany(Absensi::class, 'pengguna_id', 'user_id');
    }

    public function izin()
    {
        return $this->hasMany(Izin::class, 'pengguna_id', 'user_id');
    }

    public function jadwalShift()
    {
        return $this->hasMany(JadwalShift::class, 'pengguna_id', 'user_id');
    }
}