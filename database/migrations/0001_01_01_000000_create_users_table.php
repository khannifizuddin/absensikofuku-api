<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('lokasi_perusahaan', function (Blueprint $table) {
            $table->id('lokasi_id');
            $table->string('nama_lokasi');
            $table->decimal('lintang', 10, 7);
            $table->decimal('garis_bujur', 10, 7);
            $table->unsignedInteger('radius_meter')->default(100);
            $table->timestamps();
        });

        Schema::create('pengguna', function (Blueprint $table) {
            $table->id('user_id');
            $table->string('nama_pengguna')->unique();
            $table->enum('peran', ['member', 'superuser'])->default('member');
            $table->string('kata_sandi');
            $table->foreignId('lokasi_id')->nullable()
                ->constrained('lokasi_perusahaan', 'lokasi_id')->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('sessions', function (Blueprint $table) {
            $table->string('id')->primary();
            $table->foreignId('user_id')->nullable()->index();
            $table->string('ip_address', 45)->nullable();
            $table->text('user_agent')->nullable();
            $table->longText('payload');
            $table->integer('last_activity')->index();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('sessions');
        Schema::dropIfExists('pengguna');
        Schema::dropIfExists('lokasi_perusahaan');
    }
};