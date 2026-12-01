<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ProfilPengguna extends Model
{
    protected $table = 'profil_pengguna';
    protected $primaryKey = 'user_id';
    public $incrementing = false;

    protected $fillable = [
    'user_id',
    'nama_lengkap',
    'tanggal_lahir',
    'tanggal_efektif_kerja',
    'jobdesk',
    'departemen',
    'foto_profil',
];

    protected function casts(): array
    {
        return [
            'tanggal_lahir' => 'date:Y-m-d',
            'tanggal_efektif_kerja' => 'date:Y-m-d',
        ];
    }

    public function pengguna()
    {
        return $this->belongsTo(User::class, 'user_id', 'user_id');
    }
}