<?php

namespace App\Services;

class GeoService
{
    /**
     * Menghitung jarak antara dua titik koordinat GPS dalam satuan meter
     * menggunakan rumus Haversine.
     */
    public function hitungJarakMeter(
        float $lat1,
        float $lon1,
        float $lat2,
        float $lon2
    ): float {
        $earthRadius = 6371000; // Radius bumi dalam meter

        $dLat = deg2rad($lat2 - $lat1);
        $dLon = deg2rad($lon2 - $lon1);

        $a = sin($dLat / 2) ** 2
            + cos(deg2rad($lat1))
            * cos(deg2rad($lat2))
            * sin($dLon / 2) ** 2;

        $c = 2 * atan2(sqrt($a), sqrt(1 - $a));

        return round($earthRadius * $c, 2);
    }

    /**
     * Memeriksa apakah koordinat berada di dalam radius yang diizinkan.
     *
     * @return array{jarak_meter: float, dalam_radius: bool}
     */
    public function cekRadius(
        float $userLat,
        float $userLon,
        float $targetLat,
        float $targetLon,
        int $radiusMeter
    ): array {
        $jarak = $this->hitungJarakMeter($userLat, $userLon, $targetLat, $targetLon);

        return [
            'jarak_meter' => $jarak,
            'dalam_radius' => $jarak <= $radiusMeter,
        ];
    }
}