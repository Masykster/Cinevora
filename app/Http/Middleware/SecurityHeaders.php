<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class SecurityHeaders
{
    public function handle(Request $request, Closure $next): Response
    {
        $response = $next($request);

        $response->headers->add([
            'X-Content-Type-Options' => 'nosniff',
            'X-Frame-Options' => 'SAMEORIGIN',
            'Referrer-Policy' => 'strict-origin-when-cross-origin',
            'Permissions-Policy' => 'camera=(), microphone=(), geolocation=()',
            // Scripts and styles are still inline, so this only covers framing, plugins and <base>.
            'Content-Security-Policy' => "frame-ancestors 'self'; object-src 'none'; base-uri 'self'",
        ]);

        if (! headers_sent()) {
            header_remove('X-Powered-By');
        }

        return $response;
    }
}
