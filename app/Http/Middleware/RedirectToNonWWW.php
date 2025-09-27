<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class RedirectToNonWWW
{
    public function handle(Request $request, Closure $next): Response
    {
        $host = $request->getHost();

        // Check if the request is not using HTTPS or contains 'www.'
        if (!$request->secure() || str_starts_with($host, 'www.')) {
            // Redirect to non-www HTTPS version
            $newUrl = 'https://shojag.com' . $request->getRequestUri();
            return redirect()->to($newUrl, 301);
        }

        return $next($request);
    }
}

