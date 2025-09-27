<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Fnf;
use App\Models\User;
use App\Models\Fnflocation;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;
use App\Services\FirebaseNotificationService;
use Illuminate\Http\Request;

class FnFController extends Controller
{

    protected $firebaseService;
    public function __construct(FirebaseNotificationService $firebaseService)
    {
        $this->firebaseService = $firebaseService;
    }
    /**
     * Display a listing of the resource.
     */


    /**
     * Store a newly created resource in storage.
     */
    public function search_fnf(Request $request)
    {

        $request->validate([
            'parent_id' => 'required',
            'phone' => 'required',
        ]);

        $parent = DB::table('users')->find($request->parent_id);
        $user = DB::table('users')->where('phone', $request->phone)->where('type_id', 1)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'fnf_status' => 0,
                'message' => 'User not found',
                'id' => null,
                'name' => null,
                'phone' => null,
                'profile_pic' => null,
            ]);
        } else {

            if ($parent->premium_expire_at < now()) {
                return response()->json([
                    'success' => false,
                    'message' => 'You are not a premium user',
                ]);
            }

            $check = DB::table('fnfs')->where('parent_id', $request->parent_id)->where('child_id', $user->id)->first();
            if ($check) {
                return response()->json([
                    'success' => true,
                    'fnf_status' => $check->status,
                    'message' => 'Already accepted or requested',
                    'id' => $user->id,
                    'name' => $user->first_name . ' ' . $user->last_name,
                    'phone' => $user->phone,
                    'profile_pic' => $user->profile_pic ? asset('storage/' . $user->profile_pic) : null,

                ]);
            } else {
                return response()->json([
                    'success' => true,
                    'fnf_status' => 0,
                    'message' => 'Not accepted or requested',
                    'id' => $user->id,
                    'name' => $user->first_name . ' ' . $user->last_name,
                    'phone' => $user->phone,
                    'profile_pic' => $user->profile_pic ? asset('storage/' . $user->profile_pic) : null,
                ]);
            }
        }
    }

    public function request_fnf(Request $request)
    {
        $request->validate([
            'parent_id' => 'required',
            'child_id' => 'required',
        ]);

        $count_fnf = DB::table('fnfs')->where('parent_id', $request->parent_id)->count();
        if ($count_fnf >= 5) {
            return response()->json([
                'success' => false,
                'message' => 'You can request maximum 5 users',
            ]);
        }

        $user = User::find($request->parent_id);
        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found'
            ]);
        } else {

            if ($user->premium_expire_at < now()) {
                return response()->json([
                    'success' => false,
                    'message' => 'You are not a premium user',
                ]);
            }

            $check = DB::table('fnfs')->where('parent_id', $request->parent_id)->where('child_id', $request->child_id)->first();
            if ($check) {
                return response()->json([
                    'success' => false,
                    'message' => 'Already requested',

                ]);
            }

            $fnf = Fnf::create([
                'parent_id' => $request->parent_id,
                'child_id' => $request->child_id,
            ]);

            if ($fnf) {
                $parent_name = $user->first_name . ' ' . $user->last_name;
                $response = $this->firebaseService->fnf_request_alert($parent_name, $request->child_id, $fnf);
                return response()->json([
                    'success' => true,
                    'message' => 'FnF added successfully'
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Failed to add FnF'
                ]);
            }
        }
    }


    public function accept_fnf(Request $request)
    {

        $request->validate([
            'fnf_id' => 'required',
        ]);

        $fnf = Fnf::find($request->fnf_id);
        if (!$fnf) {
            return response()->json([
                'success' => false,
                'id' => null,
                'fnf_status' => 0,
                'message' => 'No data found'
            ]);
        }

        $accept = $fnf->status = 2;
        $fnf->latitude = $fnf->userlocation->latitude;
        $fnf->longitude = $fnf->userlocation->longitude;
        $fnf->save();

        if ($accept) {
            $response = $this->firebaseService->accept_fnf_notification($fnf);
        }

        return response()->json([
            'success' => true,
            'id' => $fnf->id,
            'fnf_status' => $fnf->status,
            'message' => 'Success'
        ]);
    }


    public function reject_fnf(Request $request)
    {
        $request->validate([
            'fnf_id' => 'required',
        ]);

        DB::table('fnfs')->where('id', $request->fnf_id)->delete();
        return response()->json([
            'success' => true,
            'message' => 'FnF deleted successfully'
        ]);
    }


    public function cancel_sent_fnf(Request $request)
    {
        $request->validate([
            'fnf_id' => 'required',
        ]);

        $fnf = DB::table('fnfs')->where('id', $request->fnf_id)->where('status', 1)->delete();
        if (!$fnf) {
            return response()->json([
                'success' => false,
                'message' => 'No data found'
            ]);
        }
        return response()->json([
            'success' => true,
            'message' => 'Sent FnF deleted successfully'
        ]);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function fnf_delete(Request $request)
    {
        $fnf = DB::table('fnfs')->where('id', $request->fnf_id)->where('status', 2)->first();
        if (!$fnf) {
            return response()->json([
                'success' => false,
                'message' => 'No data found'
            ]);
        }

        DB::table('fnfs')->where('id', $request->fnf_id)->delete();

        return response()->json([
            'success' => true,
            'message' => 'FnF deleted successfully'
        ]);
    }

  

    public function location_share_status_fnf(Request $request)
    {
        
        $request->validate([
            'fnf_id' => 'required|integer',
            'share_status' => 'required|string',
            'time_limit' => 'nullable|string',
        ]);

        $fnf = Fnf::find($request->fnf_id);
         
        if ($fnf) {

      
            $update =  $fnf->share_status = $request->share_status;
                       $fnf->time_limit = $request->time_limit;
                       $fnf->save();
           
           if($update){
               $response = $this->firebaseService->location_share_status_update_notification($fnf);
               $this->update_location_fnf($fnf->child_id, $fnf->userlocation->latitude, $fnf->userlocation->longitude);
           }

            return response()->json([
                'success' => true,
                'message' => 'Share status updated successfully',
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Something went wrong. FNF record not found.',
            ]);
        }
    }


    public function fnf_location_label_add(Request $request)
    {
        $request->validate([
            'latitude' => 'required|numeric',
            'longitude' => 'required|numeric',
            'label' => 'required|string',
            'fnf_id' => 'required|integer',
        ]);

        $count_address = DB::table('fnflocations')->where('fnf_id', $request->fnf_id)->count();
        if ($count_address >= 2) {
            return response()->json([
                'success' => false,
                'message' => 'You can add maximum 2 locations',
            ]);
        }

        $fnfLocation = Fnflocation::create([
            'latitude' => $request->latitude,
            'longitude' => $request->longitude,
            'label' => $request->label,
            'fnf_id' => $request->fnf_id,
        ]);

        if ($fnfLocation) {
            return response()->json([
                'success' => true,
                'message' => 'FnF location added successfully',
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Failed to add FNF location',
            ]);
        }
    }

    public function fnf_location_label_delete(Request $request)
    {
        $request->validate([
            'fnf_location_id' => 'required|integer',
        ]);

        $fnfLocation = Fnflocation::find($request->fnf_location_id);

        if ($fnfLocation) {
            $fnfLocation->delete();
            return response()->json([
                'success' => true,
                'message' => 'FnF location deleted successfully',
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'FnF location not found',
            ]);
        }
    }

    public function incoming_fnf(Request $request)
    {
        try {
            $request->validate([
                'user_id' => 'required|exists:users,id',
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'User does not exist',
            ], 422);
        }

        $fnfs = Fnf::where('child_id', $request->user_id)->get();

        if ($fnfs->isEmpty()) {
            return response()->json([
                'success' => false,
                'message' => 'No data found'
            ]);
        }

        $myFnfs = $fnfs->map(function ($fnf) {
            $userName = $fnf->userparent ? $fnf->userparent->first_name . ' ' . $fnf->userparent->last_name : 'N/A';
            return [
                'id' => $fnf->id,
                'is_accepted' => $fnf->status == 2 ? true : false,
                'user_id' => $fnf->userparent->id,
                'user_name' => $userName,
                'user_phone' => $fnf->userparent->phone ?? 'N/A',
                'image' => $fnf->userparent->profile_pic ? asset('storage/' . $fnf->userparent->profile_pic) : null,
                'share_status' => $fnf->share_status,
                'time_limit' => $fnf->time_limit,
                'created_at' => $fnf->created_at,
                'updated_at' => $fnf->updated_at,
            ];
        });

        return response()->json([
            'success' => true,
            'message' => 'FnFs retrieved successfully.',
            'data' => $myFnfs,
        ]);
    }

    public function outgoing_fnf(Request $request)
    {

        try {
            $request->validate([
                'user_id' => 'required|exists:users,id',
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'User does not exist',
            ], 422);
        }

        $user = User::where('id', $request->user_id)->first();

        if ($user->premium_expire_at < now()) {
            return response()->json([
                'success' => false,
                'message' => 'You are not a premium user or your subscription is expired',
                'data' => null,
            ]);
        }


        if ($user->fnf->isEmpty()) {
            return response()->json([
                'success' => false,
                'message' => 'No data found'
            ]);
        }


        $myFnfs = $user->fnf->map(function ($fnf) {
            $userName = $fnf->userchild ? $fnf->userchild->first_name . ' ' . $fnf->userchild->last_name : 'N/A';
            return [
                'id' => $fnf->id,
                'is_accepted' => $fnf->status == 2 ? true : false,
                'user_id' => $fnf->userchild->id,
                'user_name' => $userName,
                'user_phone' => $fnf->userchild->phone ?? 'N/A',
                'image' => $fnf->userchild->profile_pic ? asset('storage/' . $fnf->userchild->profile_pic) : null,
                'latitude' => $fnf->latitude,
                'longitude' => $fnf->longitude,
                'last_update_time' => $fnf->updated_at,
                'share_status' => $fnf->share_status,
                'time_limit' => $fnf->time_limit,
                'locations' => $fnf->fnflocation,
                'created_at' => $fnf->created_at,
                'updated_at' => $fnf->updated_at,
            ];
        });

        return response()->json([
            'success' => true,
            'message' => 'FnFs retrieved successfully.',
            'data' => $myFnfs,
        ]);
    }


    public function fnf_detail(Request $request)
    {
        // Fetch the FnF record by ID
        $fnf = Fnf::find($request->fnf_id);
    
        // Check if the FnF record exists
        if (!$fnf) {
            return response()->json([
                'success' => false,
                'message' => 'FnF not found.',
            ], 404);
        }
    
        // Prepare the response data
        $data = [
            'id' => $fnf->id,
            'user_id' => $fnf->child_id,
            'latitude' => $fnf->latitude,
            'longitude' => $fnf->longitude,
            'last_update_time' => $fnf->updated_at,
            'share_status' => $fnf->share_status,
            'time_limit' => $fnf->time_limit,
            'created_at' => $fnf->created_at,
            'updated_at' => $fnf->updated_at,
        ];
    
        // Return a successful response with the data
        return response()->json([
            'success' => true,
            'message' => 'FnF retrieved successfully.',
            'data' => $data,
        ]);
    }
    

    public function update_location_fnf($user_id, $latitude, $longitude)
    {

        $fnfs = Fnf::where('child_id', $user_id)->get();

        if ($fnfs->isEmpty()){
            return false;
        }

        foreach ($fnfs as $key => $fnf) {
            $old_lat = $fnf->latitude;
            $old_long = $fnf->longitude;

            $is_location_updated = false;

            if ($fnf->share_status == 'unlimited') {
                try {

                    $fnf->latitude = $latitude;
                    $fnf->longitude = $longitude;
                    $fnf->save();

                    $is_location_updated = true;
                    \Log::info('Location updated', ['fnf_id' => $fnf->id]);
                } catch (\Exception $e) {
                    \Log::error('Location update failed', ['error' => $e->getMessage()]);
                }
            } elseif ($fnf->share_status == 'limited') {
                if (Carbon::parse($fnf->time_limit)->greaterThan(now())) {

                    try {
                        $fnf->latitude = $latitude;
                        $fnf->longitude = $longitude;
                        $fnf->save();
                        $is_location_updated = true;
                        \Log::info('Location updated', ['fnf_id' => $fnf->id]);
                    } catch (\Exception $e) {
                        \Log::error('Location update failed', ['error' => $e->getMessage()]);
                    }
                }
            }


            if ($is_location_updated) {
                if ($fnf->fnflocation) {
                    foreach ($fnf->fnflocation as $location) {
                        $user_latitude = $fnf->userlocation->latitude;
                        $user_longitude = $fnf->userlocation->longitude;
                        $fnf_location_label = $location->label;

                        try {

                            $distance = $this->calculateDistanceInMeters(
                                $user_latitude,
                                $user_longitude,

                                $location->latitude,
                                $location->longitude
                            );

                               $old_distance = $this->calculateDistanceInMeters(
                                $old_lat,
                                $old_long,
                                $location->latitude,
                                $location->longitude
                            );

                            if($old_distance <= 100){
                                //   already informed
                            }else{
                                if ($distance <= 100){
                                    $response = $this->firebaseService->user_reach_fnflocation_notification($fnf,$fnf_location_label);
                                }
                            }
                            \Log::info('Location retrieved', ['fnf_id' => $fnf->id]);
                        } catch (\Exception $e) {
                            \Log::error('Location retrieval failed', ['error' => $e->getMessage()]);
                        }
                    }
                }

            }
        }
    }


    function calculateDistanceInMeters($lat1, $lon1, $lat2, $lon2)
    {
        // Earth's radius in meters
        $earthRadius = 6371000; // 6371 km * 1000 = 6371000 meters

        // Convert latitude and longitude from degrees to radians
        $lat1 = deg2rad($lat1);
        $lon1 = deg2rad($lon1);
        $lat2 = deg2rad($lat2);
        $lon2 = deg2rad($lon2);

        // Differences in coordinates
        $latDelta = $lat2 - $lat1;
        $lonDelta = $lon2 - $lon1;

        // Haversine formula
        $a = sin($latDelta / 2) * sin($latDelta / 2) +
            cos($lat1) * cos($lat2) *
            sin($lonDelta / 2) * sin($lonDelta / 2);

        $c = 2 * atan2(sqrt($a), sqrt(1 - $a));

        // Calculate distance in meters
        $distance = $earthRadius * $c;

        return round($distance); // Returns distance in meters, rounded to nearest meter
    }
}
