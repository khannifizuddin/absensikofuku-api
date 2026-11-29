<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class EnsureRole
{
    /**
     * Izinkan request hanya untuk pengguna dengan peran tertentu.
     * Contoh pemakaian di route: ->middleware('role:superuser')
     */
    public function handle(Request $request, Closure $next, string ...$roles): Response
    {
        $user = $request->user();

        if (! $user || ! in_array($user->peran, $roles, true)) {
            return response()->json(['message' => 'Anda tidak punya akses.'], 403);
        }

        return $next($request);
    }
}