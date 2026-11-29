<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Izin extends Model
{
    protected $table = 'izin';
    protected $primaryKey = 'izin_id';

    protected $fillable = [
        'pengguna_id', 'jenis_izin', 'tgl_mulai', 'tgl_selesai',
        'alasan', 'file_lampiran', 'status', 'disetujui_oleh',
    ];

    protected function casts(): array
    {
        return [
            'tgl_mulai' => 'date:Y-m-d',
            'tgl_selesai' => 'date:Y-m-d',
        ];
    }

    public function pengguna()
    {
        return $this->belongsTo(User::class, 'pengguna_id', 'user_id');
    }

    public function penyetuju()
    {
        return $this->belongsTo(User::class, 'disetujui_oleh', 'user_id');
    }
}