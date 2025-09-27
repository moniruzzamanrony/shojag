<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Support\Facades\App;
use Illuminate\Support\Facades\Auth;

class SetLocale
{
    public function handle($request, Closure $next, ...$guards)
    {
        $guard = $guards[0] ?? 'web';

        if (Auth::guard($guard)->check()) {
            if ($guard === 'admin') {
                // Check the type of admin and redirect accordingly
                $adminType = Auth::guard('admin')->user()->type;

                if ($adminType === 'police-admin') {
                    return redirect('/police-admin-dashboard');
                } elseif ($adminType === 'super-admin') {
                    return redirect('/super-admin-dashboard');
                }
            }

            return redirect('/home'); // or another default route
        }

        return $next($request);
    }
}
