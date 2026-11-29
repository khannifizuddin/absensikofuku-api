<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class JadwalShift extends Model
{
    protected $table = 'jadwal_shift';
    protected $primaryKey = 'jadwal_id';

    protected $fillable = ['shift_id', 'pengguna_id', 'tanggal'];

    protected function casts(): array
    {
        return ['tanggal' => 'date:Y-m-d'];
    }

    public function shift()
    {
        return $this->belongsTo(Shift::class, 'shift_id', 'shift_id');
    }

    public function pengguna()
    {
        return $this->belongsTo(User::class, 'pengguna_id', 'user_id');
    }

    public function absensi()
    {
        return $this->hasOne(Absensi::class, 'jadwal_id', 'jadwal_id');
    }
}