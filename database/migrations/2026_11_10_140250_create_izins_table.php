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
        Schema::create('izin', function (Blueprint $table) {
        $table->id('izin_id');
        $table->foreignId('pengguna_id')->constrained('pengguna', 'user_id')->cascadeOnDelete();
        $table->enum('jenis_izin', ['cuti', 'sakit', 'dinas_luar']);
        $table->date('tgl_mulai');
        $table->date('tgl_selesai');
        $table->text('alasan');
        $table->string('file_lampiran')->nullable();
        $table->enum('status', ['menunggu', 'disetujui', 'ditolak'])->default('menunggu');
        $table->foreignId('disetujui_oleh')->nullable()
            ->constrained('pengguna', 'user_id')->nullOnDelete();
        $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('izins');
    }
};
