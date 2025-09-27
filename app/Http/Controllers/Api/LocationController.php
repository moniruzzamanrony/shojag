<?php

namespace App\Http\Controllers\Api;

use Illuminate\Http\Request;
use App\Events\LocationUpdated;
use Illuminate\Support\Facades\DB;

class LocationController extends BaseController
{
   
    public function updateLocation(Request $request)
    {
        // Validate the incoming request
        $request->validate([
            'user_id' => 'required|integer',
            'alert_id' => 'required|integer',
            'latitude' => 'required|numeric',
            'longitude' => 'required|numeric',
        ]);
    
        // Update the helper's location in the user_locations table
        DB::table('user_locations')
            ->updateOrInsert(
                ['user_id' => $request->user_id],

                [
                    'latitude' => $request->latitude,
                    'longitude' => $request->longitude,
                    'updated_at' => now()
                ]
            );
    
        // Trigger broadcast event for real-time location update
        event(new LocationUpdated($request->latitude, $request->longitude, $request->user_id, $request->alert_id));
    
        return response()->json(['message' => 'Location updated successfully.']);
    }
}
