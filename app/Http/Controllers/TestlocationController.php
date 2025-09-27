<?php

namespace App\Http\Controllers;

use App\Models\Testlocation;
use Illuminate\Http\Request;

class TestlocationController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        $testlocation = Testlocation::all();
        if ($testlocation) {
            return response()->json($testlocation);
        } else {
            return response()->json(['message' => 'Testlocation not found.'], 404);
        }
    }

    /**
     * Show the form for creating a new resource.
     */


    public function store(Request $request)
    {
        $input = $request->all();
        $testlocation = Testlocation::create($input);
        if ($testlocation) {
            return response()->json(['message' => 'Testlocation created successfully.'], 200);
        } else {
            return response()->json(['message' => 'Testlocation created failed.'], 400);
        }
    }




    public function destroy($id)
    {
        if ($id == 0) {

            $locations = Testlocation::all();

            foreach ($locations as $location) {
                $location->delete();
            }

            if ($locations) {
                return response()->json(['message' => 'Location deleted successfully'], 200);
            }

            return response()->json(['message' => 'Location not found'], 404);
        }else {
            $location = Testlocation::find($id);
            if (!empty($location)) {
                $location->delete();
                return response()->json(['message' => 'Location deleted successfully'], 200);
            } else {
                return response()->json(['message' => 'Location not found'], 404);
            }
        }
    }
}
