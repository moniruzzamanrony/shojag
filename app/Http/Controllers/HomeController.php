<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class HomeController extends Controller
{

    /**
     * Create a new controller instance.
     *
     * @return void
     */
    public function __construct()
    {
        $this->middleware('auth');
    }

    /**
     * Show the application dashboard.
     *
     * @return \Illuminate\Contracts\Support\Renderable
     */


     public function home(Request $request) {
        
        return view('index');
     }

    public function index()
    {
        if(Auth::user()->type_id == 5) {
            return view('admindashboard');
        }elseif(Auth::user()->type_id == 6) {
            return view('policedashboard');
        }else{
            return redirect()->route('login');
        }
    }

    
}
