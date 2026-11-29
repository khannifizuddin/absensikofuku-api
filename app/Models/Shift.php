<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Shift extends Model
{
    protected $table = 'shift';
    protected $primaryKey = 'shift_id';

    protected $fillable = ['nama_shift', 'jam_masuk', 'jam_keluar', 'toleransi_menit'];

    protected function casts(): array
    {
        return ['toleransi_menit' => 'integer'];
    }

    public function jadwal()
    {
        return $this->hasMany(JadwalShift::class, 'shift_id', 'shift_id');
    }
}