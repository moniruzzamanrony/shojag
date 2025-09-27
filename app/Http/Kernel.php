<?php

namespace App\Http;

use Illuminate\Foundation\Http\Kernel as HttpKernel;

class Kernel extends HttpKernel
{
    protected $middlewareAliases = [
        \App\Http\Middleware\RedirectToNonWWW::class, // Add this line
    ];
    
}

