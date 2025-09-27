<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Friend;
use App\Models\FriendLocation;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use Carbon\Carbon;
use App\Services\FirebaseNotificationService;

class FriendController extends Controller
{

    protected $firebaseService;
    public function __construct(FirebaseNotificationService $firebaseService)
    {
        $this->firebaseService = $firebaseService;
    }


    public function search_friend(Request $request)
    {
        $request->validate([
            'phone' => 'required',
        ]);

        $sender = ($request->user());

        $receiver = DB::table('users')->where('phone', $request->phone)->where('type_id', 1)->first();
        if (!$receiver) {
            return response()->json([
                'success' => false,
                'status' => null,
                'message' => 'User not found',
                'user_id' => null,
                'name' => null,
                'phone' => null,
                'profile_pic' => null,
            ]);
        } else {

            if ($sender->premium_expire_at < now()) {
                return response()->json([
                    'success' => false,
                    'message' => 'You are not a premium user',
                ]);
            }

            if ($receiver->premium_expire_at < now()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Receiver is not a premium user',
                ]);
            }

            $check = Friend::where(function ($query) use ($sender) {
                $query->where('sender_id', $sender->id)
                    ->orWhere('receiver_id', $sender->id);
            })
                ->where(function ($query) use ($receiver) {
                    $query->where('receiver_id', $receiver->id)
                        ->orWhere('sender_id', $receiver->id);
                })
                ->first();

            if ($check) {

                return response()->json([
                    'success' => true,
                    'status' => $check->status,
                    'message' => 'Already accepted or requested by you',
                    'user_id' => $receiver->id,
                    'name' => $receiver->first_name . ' ' . $receiver->last_name,
                    'phone' => $receiver->phone,
                    'profile_pic' => $receiver->profile_pic ? asset('storage/' . $receiver->profile_pic) : null,

                ]);
            } else {
                return response()->json([
                    'success' => true,
                    'status' => null,
                    'message' => 'Not accepted or requested',
                    'user_id' => $receiver->id,
                    'name' => $receiver->first_name . ' ' . $receiver->last_name,
                    'phone' => $receiver->phone,
                    'profile_pic' => $receiver->profile_pic ? asset('storage/' . $receiver->profile_pic) : null,
                ]);
            }
        }
    }

    /**
     * Show the form for creating a new resource.
     */
    public function request_friend(Request $request)
    {
        $request->validate([
            'sender_id' => 'required',
            'receiver_id' => 'required',
        ]);

        $self = DB::table('users')->find($request->sender_id);

        if ($self->premium_expire_at < now()) {
            return response()->json([
                'success' => false,
                'message' => 'You are not a premium user',
            ]);
        }

        $count_fnf = DB::table('friends')->where('sender_id', $request->sender_id)
            ->orwhere('receiver_id', $request->sender_id)->count();


        if ($count_fnf >= 10) {
            return response()->json([
                'success' => false,
                'message' => 'You can request maximum 10 users',
            ]);
        }

        $receiver_id = User::find($request->receiver_id);

        if (!$receiver_id) {
            return response()->json([
                'success' => false,
                'message' => 'Target user not found'
            ]);
        } else {
            if ($receiver_id->premium_expire_at < now()) {
                return response()->json([
                    'success' => false,
                    'message' =>  $receiver_id->first_name . ' ' .  $receiver_id->last_name . ' is not a premium user',
                ]);
            }

            $check = DB::table('friends')->where('sender_id', $request->sender_id)->where('receiver_id', $request->receiver_id)->first();
            if ($check) {
                return response()->json([
                    'success' => false,
                    'message' => 'Already requested',
                ]);
            }

            $friend = Friend::create([
                'status' => 1,
                'sender_id' => $request->sender_id,
                'receiver_id' => $request->receiver_id,
            ]);

            if ($friend) {
                $sender_name =   $self->first_name . ' ' .   $self->last_name;
                $response = $this->firebaseService->fnf_request_alert($sender_name, $request->receiver_id, $friend);

                return response()->json([
                    'success' => true,
                    'message' => 'Friend request successfully'
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Failed to add FnF'
                ]);
            }
        }
    }

    /**
     * Store a newly created resource in storage.
     */
    public function accept_friend_request(Request $request)
    {
        $request->validate([
            'friend_id' => 'required',
        ]);

        $friend = Friend::find($request->friend_id);
        if (!$friend) {
            return response()->json([
                'success' => false,
                'id' => null,
                'status' => 0,
                'message' => 'No data found'
            ]);
        }

        if ($friend->status == 2) {
            return response()->json([
                'success' => false,
                'id' => $friend->id,
                'status' => $friend->status,
                'message' => 'Already accepted'
            ]);
        }

        $friend->status = 2;

        if ($friend->save()) {
            try {
                $response = $this->firebaseService->accept_fnf_notification($friend);
            } catch (\Throwable $e) {
            }
        }

        return response()->json([
            'success' => true,
            'id' => $friend->id,
            'status' => $friend->status,
            'message' => 'Success'
        ]);
    }



    /**
     * Update the specified resource in storage.
     */
    public function friend_detail(Request $request)
    {

        $request->validate([
            'friend_id' => 'required',
        ]);

        $user = ($request->user());

        $friend = Friend::find($request->friend_id);
        if (!$friend) {
            return response()->json([
                'success' => false,
                'message' => 'Friend not found.',
            ], 404);
        }

        if ($friend->sender_id == $user->id) {

                $premium_status = true;
                if ($friend->receiver->premium_expire_at < now()) {
                    $premium_status = false;
                }

            $data = [
                'id' => $friend->id,
                'user_id' => $friend->receiver_id,
                'user_phone' => $friend->receiver->phone,
                'user_name' => $friend->receiver->first_name . ' ' . $friend->receiver->last_name,
                'image' => $friend->receiver->profile_pic ? asset('storage/' . $friend->receiver->profile_pic) : null,
                'type' => 'sender',
                'status' => $friend->status,
                'premium_status' =>  $premium_status,
                'latitude' => $premium_status == true ? $friend->receiver_latitude : null,
                'longitude' => $premium_status == true ? $friend->receiver_longitude : null,
                'location_update_time' => $premium_status = true ? $friend->receiver_location_updated_at : null,
                'self_share_status' => $friend->sender_share_status,
                'friend_share_status' => $friend->receiver_share_status,
                'self_time_limit' => $friend->sender_time_limit,
                'friend_time_limit' => $friend->receiver_time_limit,
                'locations' => $premium_status = true ? $friend->friendlocation()->where('user_id', $friend->receiver_id)->get() : [],
                'message' => $premium_status = true ? $friend->receiver_message : null,
                'message_time' => $premium_status = true ? $friend->receiver_message_time : null
            ];
        } else {

                $premium_status = true;
                if ($friend->sender->premium_expire_at < now()) {
                    $premium_status = false;
                }

            $data = [
                'id' => $friend->id,
                'user_id' => $friend->sender_id,
                'user_phone' => $friend->sender->phone,
                'user_name' => $friend->sender->first_name . ' ' . $friend->sender->last_name,
                'image' => $friend->sender->profile_pic ? asset('storage/' . $friend->sender->profile_pic) : null,
                'type' => 'receiver',
                'status' => $friend->status,
                'premium_status' =>  $premium_status,
                'latitude' => $premium_status == true ? $friend->sender_latitude : null,
                'longitude' => $premium_status == true ? $friend->sender_longitude : null,
                'location_update_time' => $premium_status = true ? $friend->sender_location_updated_at : null,
                'self_share_status' => $friend->receiver_share_status,
                'friend_share_status' => $friend->sender_share_status,
                'self_time_limit' => $friend->receiver_time_limit,
                'friend_time_limit' => $friend->sender_time_limit,
                'locations' => $premium_status = true ? $friend->friendlocation()->where('user_id', $friend->sender_id)->get() : [],
                'message' => $premium_status = true ? $friend->sender_message : null,
                'message_time' => $premium_status = true ? $friend->sender_message_time : null
            ];
        }

        return response()->json([
            'success' => true,
            'message' => 'Friend detail retrieved successfully.',
            'data' => $data,
        ]);
    }

    /**
     * Remove the specified resource from storage.
     */

    public function friend_list(Request $request)
    {
        $request->validate([
            'user_id' => 'required|integer',
        ]);

        $userId = $request->input('user_id');
        $friends = Friend::where('sender_id', $userId)->orwhere('receiver_id', $userId)->get();

        if ($friends->isEmpty()) {
            return response()->json([
                'success' => true,
                'message' => 'No friends found for this user.',
            ], 200);
        }

        $data = array();

        foreach ($friends as $friend) {



            if ($friend->sender_id == $userId) {

                $premium_status = true;
                if ($friend->receiver->premium_expire_at < now()) {
                    $premium_status = false;
                }

                $data[] = [
                    'id' => $friend->id,
                    'user_id' => $friend->receiver_id,
                    'user_phone' => $friend->receiver->phone,
                    'user_name' => $friend->receiver->first_name . ' ' . $friend->receiver->last_name,
                    'image' => $friend->receiver->profile_pic ? asset('storage/' . $friend->receiver->profile_pic) : null,
                    'type' => 'sender',
                    'status' => $friend->status,
                    'premium_status' =>  $premium_status,
                    'latitude' =>  $premium_status = true ? $friend->receiver_latitude : null,
                    'longitude' =>  $premium_status = true ? $friend->receiver_longitude : null,
                    'location_update_time' => $premium_status = true ? $friend->receiver_location_updated_at : null,
                    'self_share_status' => $friend->sender_share_status,
                    'friend_share_status' => $friend->receiver_share_status,
                    'self_time_limit' => $friend->sender_time_limit,
                    'friend_time_limit' => $friend->receiver_time_limit,
                    'locations' => $premium_status == true ? $friend->friendlocation()->where('user_id', $friend->receiver_id)->get() : [],
                    'message' => $premium_status == true ? $friend->receiver_message : null,
                    'message_time' => $premium_status == true ? $friend->receiver_message_time : null
                ];
            } else {

                $premium_status = true;
                if ($friend->sender->premium_expire_at < now()) {
                    $premium_status = false;
                }
                $data[] = [
                    'id' => $friend->id,
                    'user_id' => $friend->sender_id,
                    'user_phone' => $friend->sender->phone,
                    'user_name' => $friend->sender->first_name . ' ' . $friend->sender->last_name,
                    'image' => $friend->sender->profile_pic ? asset('storage/' . $friend->sender->profile_pic) : null,
                    'type' => 'receiver',
                    'status' => $friend->status,
                    'premium_status' =>  $premium_status,
                    'latitude' =>  $premium_status == true ? $friend->sender_latitude : null,
                    'longitude' => $premium_status == true ? $friend->sender_longitude : null,
                    'location_update_time' => $premium_status == true ? $friend->sender_location_updated_at : null,
                    'self_share_status' => $friend->receiver_share_status,
                    'friend_share_status' => $friend->sender_share_status,
                    'self_time_limit' => $friend->receiver_time_limit,
                    'friend_time_limit' => $friend->sender_time_limit,
                    'locations' => $premium_status == true ? $friend->friendlocation()->where('user_id', $friend->sender_id)->get() : [],
                    'message' =>  $premium_status == true ? $friend->sender_message : null,
                    'message_time' => $premium_status == true ? $friend->sender_message_time : null
                ];
            }
        }

        return response()->json([
            'success' => true,
            'message' => 'Friend list retrieved successfully.',
            'data' => $data,
        ]);
    }




    public function delete_friend(Request $request)
    {
        $request->validate([
            'friend_id' => 'required',
            'user_id' => 'required',
        ]);

        $friend = DB::table('friends')->where('id', $request->friend_id)->delete();
        if (!$friend) {
            return response()->json([
                'success' => false,
                'message' => 'Friend not found.',
            ]);
        }

        return response()->json([
            'success' => true,
            'message' => 'Friend deleted successfully'
        ]);
    }

    public function friend_location_label_add(Request $request)
    {
        $request->validate([
            'latitude' => 'required|numeric',
            'longitude' => 'required|numeric',
            'label' => 'required|string',
            'friend_id' => 'required|integer',
            'user_id' => 'required|integer',
        ]);


        $count_address = DB::table('friend_locations')->where('friend_id', $request->friend_id)->where('user_id', $request->user_id)->count();


        if ($count_address >= 2) {
            return response()->json([
                'success' => false,
                'message' => 'You can add maximum 2 locations',
            ]);
        }

        $fnfLocation = FriendLocation::create([
            'latitude' => $request->latitude,
            'longitude' => $request->longitude,
            'label' => $request->label,
            'friend_id' => $request->friend_id,
            'user_id' => $request->user_id,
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

    public function friend_location_label_delete(Request $request)
    {

        $request->validate([
            'friend_location_id' => 'required|integer',
        ]);

        $fnfLocation = FriendLocation::find($request->friend_location_id);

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

    public function friend_message_update(Request $request)
    {
        $request->validate([
            'friend_id' => 'required|integer',
            'user_id' => 'required|integer',
            'message' => 'required|string',
        ]);

        $friend = Friend::find($request->friend_id);
        if ($friend) {
            if ($friend->sender_id == $request->user_id) {
                $friend->sender_message = $request->message;
                $friend->sender_message_time = Carbon::now();
            } else {
                $friend->receiver_message = $request->message;
                $friend->receiver_message_time = Carbon::now();
            }

            if ($friend->save()) {
                return response()->json([
                    'success' => true,
                    'message' => 'Message updated successfully',
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Failed to update message',
                ]);
            }
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Friend not found',
            ]);
        }
    }

    public function location_share_status_friend(Request $request)
    {


        $user = ($request->user());

        $request->validate([
            'friend_id' => 'required|integer',
            'share_status' => 'required|string',
            'time_limit' => 'nullable|string',
        ]);

        $friend = Friend::find($request->friend_id);

        if ($friend) {
            $update = false;

            if ($friend->sender_id == $user->id) {
                $is_sender = true;
                $update = $friend->sender_share_status = $request->share_status;
                $friend->sender_time_limit = $request->time_limit;
                $friend->save();
            } else {
                $is_sender = false;
                $update = $friend->receiver_share_status = $request->share_status;
                $friend->receiver_time_limit = $request->time_limit;
                $friend->save();
            }

            if ($update) {
                $response = $this->firebaseService->location_share_status_update_notification_friend($friend, $is_sender);


                if ($is_sender == true) {

                    $user_id = $friend->sender_id;
                    $latitude = $friend->senderlocation->latitude;
                    $longitude = $friend->senderlocation->longitude;
                } else {

                    $user_id = $friend->receiver_id;
                    $latitude = $friend->receiverlocation->latitude;
                    $longitude = $friend->receiverlocation->longitude;
                }


                $this->update_location_friend($user_id, $latitude, $longitude);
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


    public function update_location_friend($user_id, $latitude, $longitude)
    {


        $friends = Friend::where('sender_id', $user_id)->orWhere('receiver_id', $user_id)->get();

        if ($friends->isEmpty()) {
            return false;
        }

        foreach ($friends as $key => $friend) {

            if ($user_id == $friend->sender_id) {

                $old_lat = $friend->sender_latitude;
                $old_long = $friend->sender_longitude;
                $is_location_updated = false;

                if ($friend->sender_share_status == 'unlimited') {
                    try {

                        $friend->sender_latitude = $latitude;
                        $friend->sender_longitude = $longitude;
                        $friend->sender_location_updated_at = Carbon::now();
                        $friend->save();

                        $is_location_updated = true;
                        \Log::info('Location updated', ['fnf_id' => $friend->id]);
                    } catch (\Exception $e) {
                        \Log::error('Location update failed', ['error' => $e->getMessage()]);
                    }
                } elseif ($friend->sender_share_status == 'limited') {
                    if (Carbon::parse($friend->sender_time_limit)->greaterThan(now())) {

                        try {
                            $friend->sender_latitude = $latitude;
                            $friend->sender_longitude = $longitude;
                            $friend->sender_location_updated_at = Carbon::now();
                            $friend->save();
                            $is_location_updated = true;
                            \Log::info('Location updated', ['fnf_id' => $friend->id]);
                        } catch (\Exception $e) {
                            \Log::error('Location update failed', ['error' => $e->getMessage()]);
                        }
                    }
                }


                if ($is_location_updated) {
                    if ($friend->senderaddresses) {
                         dd($friend->senderaddresses);
                        foreach ($friend->senderaddresses as $location) {

                            $fnf_location_label = $location->label;

                            try {

                                $distance = $this->calculateDistanceInMeters(
                                    $latitude,
                                    $longitude,

                                    $location->latitude,
                                    $location->longitude
                                );

                                $old_distance = 0;
                                if ($old_lat != null && $old_long != null) {
                                    $old_distance = $this->calculateDistanceInMeters(
                                        $old_lat,
                                        $old_long,
                                        $location->latitude,
                                        $location->longitude
                                    );
                                }


                                if ($old_distance <= 100) {
                                    //   already informed
                                } else {
                                    if ($distance <= 100) {
                                        $response = $this->firebaseService->user_reach_friendlocation_notification($friend, $is_sender = true, $fnf_location_label);
                                    }
                                }
                                \Log::info('Location retrieved', ['fnf_id' => $friend->id]);
                            } catch (\Exception $e) {
                                \Log::error('Location retrieval failed', ['error' => $e->getMessage()]);
                            }
                        }
                    }
                }
            } else {

                $old_lat = $friend->receiver_latitude;
                $old_long = $friend->receiver_longitude;

                $is_location_updated = false;

                if ($friend->receiver_share_status == 'unlimited') {
                    try {

                        $friend->receiver_latitude = $latitude;
                        $friend->receiver_longitude = $longitude;
                        $friend->receiver_location_updated_at = Carbon::now();
                        $friend->save();

                        $is_location_updated = true;
                        \Log::info('Location updated', ['fnf_id' => $friend->id]);
                    } catch (\Exception $e) {
                        \Log::error('Location update failed', ['error' => $e->getMessage()]);
                    }
                } elseif ($friend->receiver_share_status == 'limited') {
                    if (Carbon::parse($friend->receiver_time_limit)->greaterThan(now())) {

                        try {
                            $friend->receiver_latitude = $latitude;
                            $friend->receiver_longitude = $longitude;
                            $friend->receiver_location_updated_at = Carbon::now();
                            $friend->save();
                            $is_location_updated = true;
                            \Log::info('Location updated', ['fnf_id' => $friend->id]);
                        } catch (\Exception $e) {
                            \Log::error('Location update failed', ['error' => $e->getMessage()]);
                        }
                    }
                }


                if ($is_location_updated) {
                    if ($friend->receiveraddresses) {
                        foreach ($friend->receiveraddresses as $location) {
                            $fnf_location_label = $location->label;
                            try {

                                $distance = $this->calculateDistanceInMeters(
                                    $latitude,
                                    $longitude,
                                    $location->latitude,
                                    $location->longitude
                                );

                                $old_distance = 0;
                                if ($old_lat != null && $old_long != null) {
                                    $old_distance = $this->calculateDistanceInMeters(
                                        $old_lat,
                                        $old_long,
                                        $location->latitude,
                                        $location->longitude
                                    );
                                }


                                if ($old_distance <= 100) {
                                    //   already informed
                                } else {
                                    if ($distance <= 100) {
                                        $response = $this->firebaseService->user_reach_friendlocation_notification($friend, $is_sender = false, $fnf_location_label);
                                    }
                                }
                                \Log::info('Location retrieved', ['fnf_id' => $friend->id]);
                            } catch (\Exception $e) {
                                \Log::error('Location retrieval failed', ['error' => $e->getMessage()]);
                            }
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


    public function location_share_request_friend(Request $request)
    {

        $request->validate([
            'friend_id' => 'required',
        ]);

        $friend = Friend::find($request->friend_id);
        $user = ($request->user());
        $is_sender = $friend->sender_id == $user->id ? true : false;

        if ($friend) {
            $response = $this->firebaseService->LocationShareRequestFriend($friend, $is_sender);
            if ($response) {
                return response()->json([
                    'success' => true,
                    'message' => 'Request sent successfully.',
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Something went wrong.',
                ]);
            }
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Friend not found.',
            ]);
        }
    }
}
