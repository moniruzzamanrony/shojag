<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class PoliceLoginController extends Controller
{
    public function showLoginForm()
    {
        return view('auth.police-login');
    }

    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required'],
        ]);
    
        if (Auth::attempt($credentials + ['type_id' => 6])) {
            $request->session()->regenerate();
            return redirect()->intended(route('home'));// 
        }
    
        return back()->withErrors([
            'email' => 'Invalid credentials or unauthorized access.',
        ]);
    }

    public function logout(Request $request)
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect()->route('policeadmin.login');
    }
}
