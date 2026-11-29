<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
       Schema::create('profil_pengguna', function (Blueprint $table) {
        $table->unsignedBigInteger('user_id')->primary();
        $table->foreign('user_id')->references('user_id')->on('pengguna')->cascadeOnDelete();
        $table->string('nama_lengkap');
        $table->date('tanggal_lahir')->nullable();
        $table->date('tanggal_efektif_kerja')->nullable();
        $table->string('jobdesk')->nullable();
        $table->string('departemen')->nullable();
        $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('profil_penggunas');
    }
};
