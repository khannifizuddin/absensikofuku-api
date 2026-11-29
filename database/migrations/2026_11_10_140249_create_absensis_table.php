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
         Schema::create('absensi', function (Blueprint $table) {
        $table->id('absensi_id');
        $table->foreignId('pengguna_id')->constrained('pengguna', 'user_id')->cascadeOnDelete();
        $table->date('tanggal');
        $table->time('jam_masuk')->nullable();
        $table->time('jam_keluar')->nullable();
        $table->decimal('lat_masuk', 10, 7)->nullable();
        $table->decimal('lat_keluar', 10, 7)->nullable();
        $table->decimal('long_masuk', 10, 7)->nullable();
        $table->decimal('long_keluar', 10, 7)->nullable();
        $table->string('foto_masuk')->nullable();
        $table->string('foto_keluar')->nullable();
        $table->enum('status_kehadiran', ['hadir', 'terlambat', 'cuti', 'sakit', 'dinas_luar', 'alpha'])
            ->default('hadir');
        $table->boolean('is_suspicious')->default(false);
        $table->timestamps();

        $table->unique(['pengguna_id', 'tanggal']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('absensis');
    }
};
