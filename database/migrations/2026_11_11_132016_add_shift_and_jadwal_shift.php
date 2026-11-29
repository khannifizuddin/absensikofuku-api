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
    Schema::create('shift', function (Blueprint $table) {
        $table->id('shift_id');
        $table->string('nama_shift');
        $table->time('jam_masuk');
        $table->time('jam_keluar');
        $table->unsignedSmallInteger('toleransi_menit')->default(0);
        $table->timestamps();
    });

    Schema::create('jadwal_shift', function (Blueprint $table) {
        $table->id('jadwal_id');
        $table->foreignId('shift_id')->constrained('shift', 'shift_id')->restrictOnDelete();
        $table->foreignId('pengguna_id')->constrained('pengguna', 'user_id')->cascadeOnDelete();
        $table->date('tanggal');
        $table->timestamps();

        $table->unique(['pengguna_id', 'tanggal']);
    });

    Schema::table('absensi', function (Blueprint $table) {
        $table->foreignId('jadwal_id')->nullable()->after('absensi_id')
            ->constrained('jadwal_shift', 'jadwal_id')->nullOnDelete();
    });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
    Schema::table('absensi', function (Blueprint $table) {
        $table->dropConstrainedForeignId('jadwal_id');
    });
    Schema::dropIfExists('jadwal_shift');
    Schema::dropIfExists('shift');
    }
};
