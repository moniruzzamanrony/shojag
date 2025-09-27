<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Thana;

class HomeController extends Controller
{

    public function thana(){
        $thana = Thana::select('id', 'name')->get();
        if($thana){
            return response()->json([
                'success' => true,
                'message' => 'Thana retrieved successfully.',
                'thana' => $thana
                ]);  
        }else{
            return response()->json([
                'success' => false,
                'message' => 'Thana not found.',
                'thana' => null
            ]);
        }
          
                    
    }
}
