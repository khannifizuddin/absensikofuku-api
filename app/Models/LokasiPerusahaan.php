<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class LokasiPerusahaan extends Model
{
    protected $table = 'lokasi_perusahaan';
    protected $primaryKey = 'lokasi_id';

    protected $fillable = ['nama_lokasi', 'lintang', 'garis_bujur', 'radius_meter'];

    protected function casts(): array
    {
        return [
            'lintang' => 'float',
            'garis_bujur' => 'float',
            'radius_meter' => 'integer',
        ];
    }

    public function pengguna()
    {
        return $this->hasMany(User::class, 'lokasi_id', 'lokasi_id');
    }
}