<?php

namespace App\Http\Controllers\Api;

use App\Models\User;
use App\Models\Fnf;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Http\Request;
use Intervention\Image\Facades\Image;
use Illuminate\Support\Facades\App;
use App\Services\FirebaseNotificationService;
use Illuminate\Validation\ValidationException;



class UserController extends BaseController
{

    protected $firebaseService;
    public function __construct(FirebaseNotificationService $firebaseService)
    {
        $this->firebaseService = $firebaseService;
    }


    public function update_profile(Request $request)
    {

        $user = User::find($request->user_id);
        if ($user) {
            if (!empty($request->first_name)) {
                $user->first_name = $request->first_name;
            }

            if (!empty($request->thana_id) && $user->police) {
                $user->police->thana_id = $request->thana_id;
            }

            if (!empty($request->last_name)) {
                $user->last_name = $request->last_name;
            }

            if (!empty($request->email)) {
                $user->email = $request->email;
            }

            if (!empty($request->dob)) {
                $user->dob = $request->dob;
            }

            if (!empty($request->gender)) {
                $user->gender = $request->gender;
            }

            if (!empty($request->nid)) {
                $user->nid = $request->nid;
            }

            if (!empty($request->address)) {
                $user->address = $request->address;
            }


            if ($user->save()) {
                return response()->json([
                    'success' => true,
                    'first_name' => $request->first_name,
                    'last_name' => $request->last_name,
                    'email' => $request->email,
                    'dob' => $request->dob,
                    'gender' => $request->gender,
                    'nid' => $request->nid,
                    'address' => $request->address,
                    'thana' => $user->police ? $user->police->thana->name : null,
                    'message' => 'Profile updated successfully.',
                ]);
            } else {

                return response()->json([
                    'success' => false,
                    'message' => 'Profile not updated.',
                ]);
            }
        } else {
            return response()->json([
                'success' => false,
                'message' => 'User not found.',
            ]);
        }
    }

    public function update_password(Request $request)
    {

        if ($user = User::find($request->user_id)) {
            if (Hash::check($request->old_password, $user->password)) {
                $user->password = bcrypt($request->password);
                if ($user->save()) {
                    return response()->json([
                        'success' => true,
                        'message' => 'Password updated successfully.',
                    ]);
                } else {
                    return response()->json([
                        'success' => false,
                        'message' => 'Password not updated.',
                    ]);
                }
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Old password not matched.',
                ]);
            }
        } else {
            return $this->sendError('User not found.');
        }
    }


    public function update_profile_pic(Request $request)
    {
        $request->validate([
            'user_id' => 'required|exists:users,id',
            'profile_pic' => 'required|image|mimes:jpeg,png,jpg,gif|max:2048',
        ]);

        $user = User::find($request->user_id);
        if ($user) {
            $file = $request->file('profile_pic');

            // Sanitize file name
            $fileName = preg_replace('/[^A-Za-z0-9\_\-\.]/', '_', $file->getClientOriginalName());
            $uniqueFileName = time() . '_' . $fileName;

            // Resize the image
            $image = Image::make($file)->resize(128, 128, function ($constraint) {
                $constraint->aspectRatio();
                $constraint->upsize();
            });

            // Save the resized image to storage
            $path = 'profile/' . $uniqueFileName;
            $image->save(storage_path('app/public/' . $path));

            $user->profile_pic = $path;
            if ($user->save()) {
                $user->profile_pic = asset('storage/' . $user->profile_pic);
                return response()->json([
                    'success' => true,
                    'message' => 'Profile pic updated successfully.',
                    'profile_pic' => $user->profile_pic
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Profile pic not updated.',
                    'profile_pic' => ''
                ]);
            }
        } else {
            return response()->json([
                'success' => false,
                'message' => 'User not found.',
                'profile_pic' => ''
            ]);
        }
    }


    public function update_userlocation_old(Request $request)
    {

        $token = $request->header('Authorization');

        if (!$token) {
            return response()->json(['error' => 'Unauthorized: No token provided'], 401);
        }

        // Remove 'Bearer ' prefix if present
        $token = str_replace('Bearer ', '', $token);

        // Authenticate the user using Sanctum
        $user = Auth::guard('sanctum')->user();

        if (!$user || $user->id != $request->user_id) {
            return response()->json(['error' => 'Unauthorized: Invalid token or user mismatch'], 401);
        }
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer',
            'latitude' => 'required|numeric',
            'longitude' => 'required|numeric',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed.',
                'errors' => $validator->errors()->all(),
            ]);
        }

        $updated = DB::table('user_locations')
            ->updateOrInsert(
                ['user_id' => $request->user_id],
                [
                    'latitude' => $request->latitude,
                    'longitude' => $request->longitude,
                    'updated_at' => now(),
                ]
            );


        if ($updated === 0) {
            return response()->json([
                'success' => false,
                'message' => 'User not found in locations table.',
            ]);
        } else {
            $response = App::call('App\Http\Controllers\Api\FnFController@update_location_fnf', [
                'user_id' => $request->user_id,
                'latitude' => $request->latitude,
                'longitude' => $request->longitude,
            ]);

            if ($response == true) {
                return response()->json([
                    'success' => true,
                    'message' => 'Location updated with fnf successfully.',
                ]);
            } else {
                return response()->json([
                    'success' => true,
                    'message' => 'Location updated successfully.',
                ]);
            }
        }
    }



    public function update_userlocation(Request $request)
    {

        $token = $request->header('Authorization');

        if (!$token) {
            return response()->json(['error' => 'Unauthorized: No token provided'], 401);
        }

        // Remove 'Bearer ' prefix if present
        $token = str_replace('Bearer ', '', $token);

        // Authenticate the user using Sanctum
        $user = Auth::guard('sanctum')->user();

        if (!$user || $user->id != $request->user_id) {
            return response()->json(['error' => 'Unauthorized: Invalid token or user mismatch'], 401);
        }

        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer',
            'latitude' => 'required|numeric',
            'longitude' => 'required|numeric',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed.',
                'errors' => $validator->errors()->all(),
            ]);
        }

        $updated = DB::table('user_locations')
            ->updateOrInsert(
                ['user_id' => $request->user_id],
                [
                    'latitude' => $request->latitude,
                    'longitude' => $request->longitude,
                    'updated_at' => now(),
                ]
            );


        if ($updated === 0) {
            return response()->json([
                'success' => false,
                'message' => 'User not found in locations table.',
            ]);
        } else {

            // $response = App::call('App\Http\Controllers\Api\FnFController@update_location_fnf', [
            //     'user_id' => $request->user_id,
            //     'latitude' => $request->latitude,
            //     'longitude' => $request->longitude,
            // ]);

            $response = App::call('App\Http\Controllers\Api\FriendController@update_location_friend', [
                'user_id' => $request->user_id,
                'latitude' => $request->latitude,
                'longitude' => $request->longitude,
            ]);

            if ($response == true) {
                return response()->json([
                    'success' => true,
                    'message' => 'Location updated with fnf successfully.',
                ]);
            } else {
                return response()->json([
                    'success' => true,
                    'message' => 'Location updated successfully.',
                ]);
            }
        }
    }

    public function update_device_token(Request $request)
    {

        $user = User::find($request->user_id);
        $user->device_token = $request->device_token;
        if ($user->save()) {
            return response()->json([
                'success' => true,
                'message' => 'Device token updated successfully.',
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Device token not updated.',
            ]);
        }
    }

    public function logout(Request $request)
    {
        // Revoke the current user's (API token)
        $request->user()->currentAccessToken()->delete();
        return response()->json([
            'success' => true,
            'message' => 'Logout successfully.',
        ]);
    }

    public function delete_account(Request $request)
    {
        $user = User::find($request->user_id);

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found.',
            ]);
        }

        if (!Hash::check($request->password, $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Password not matched.',
            ]);
        }

        $user->alert?->each->delete();
        $user->created_alert_response?->each->delete(); // when any user delete himself then delete all alert response againet which alert created by him
        $user->alertresponse?->each->delete();
        $user->fnf?->each->delete();
        $user->fnfchild?->each->delete(); // when any user delete himself then delete fnf which other user added him
        $user->delete();

        return response()->json([
            'success' => true,
            'message' => 'User deleted successfully.',
        ]);
    }


    public function area_limit(Request $request)
    {

        $request->validate([
            'user_id' => 'required|exists:users,id',
            'area_limit' => 'required|integer|max:5',
        ]);

        $user = User::find($request->user_id);
        $user->area_limit = $request->area_limit;
        if ($user->save()) {
            return response()->json([
                'success' => true,
                'message' => 'Area limit updated successfully.',
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Area limit not updated.',
            ]);
        }
    }

    public function location_share_request(Request $request)
    {

        $request->validate([
            'fnf_id' => 'required',
        ]);

        $fnf_id = $request->fnf_id;

        $fnf = Fnf::find($request->fnf_id);
        if ($fnf) {
            $response = $this->firebaseService->LocationShareRequest($fnf);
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
                'message' => 'FNF not found.',
            ]);
        }
    }

    public function app_feedback(Request $request)
    {

        $request->validate([
            'user_id' => 'required|exists:users,id',
            'comment' => 'required',
        ]);

        $review = DB::table('reviews')->insert([
            'user_id' => $request->user_id,
            'comment' => $request->comment,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        if (!$review) {
            return response()->json([
                'success' => false,
                'message' => 'Review not submitted.',
            ]);
        } else {
            return response()->json([
                'success' => true,
                'message' => 'Review submitted successfully.',
            ]);
        }
    }

    public function is_premium(Request $request)
    {

        $user = DB::table('users')->select('premium_expire_at')->where('id', $request->user_id)->first();
        if ($user) {
            return response()->json([
                'success' => true,
                'is_premium' => $user->premium_expire_at < now() ? 0 : 1,
                'premium_expire_at' => $user->premium_expire_at,
                'message' => 'Premium user',

            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'User not found',
            ]);
        }
    }

    public function alert_report(Request $request)
    {

        try {
            $validatedData = $request->validate([
                'user_id' => 'required|exists:users,id',
                'alert_id' => 'required|exists:alerts,id',
                'comment' => 'required',
            ]);
        } catch (ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $e->errors(),
            ], 422);
        }

        $check = DB::table('alertreports')->where('user_id', $request->user_id)->where('alert_id', $request->alert_id)->first();
        if ($check) {
            return response()->json([
                'success' => false,
                'message' => 'Report already submitted.',
            ]);
        }

        $report = DB::table('alertreports')->insert([
            'user_id' => $request->user_id,
            'alert_id' => $request->alert_id,
            'comment' => $request->comment,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        if (!$report) {
            return response()->json([
                'success' => false,
                'message' => 'Report not submitted.',
            ]);
        } else {
            return response()->json([
                'success' => true,
                'message' => 'Report submitted successfully.',
            ]);
        }
    }



    public function authorize_user(Request $request)
    {
        $user = Auth::guard('sanctum')->user();

        if (!$user) {
            return response()->json([
                'message' => 'Unauthorized user',
                'user_id' => null,
                'is_premium' => null,
                'premium_expire_at' => null,
                'token_expire' => true

            ], 200);
        }

        $token = $request->header('Authorization');

        if ($token) {
            // Remove the 'Bearer ' prefix to get the token value
            $token = str_replace('Bearer ', '', $token);

            // Check if the token exists in the user's tokens
            $exists = $user->tokens()->where('id', $token)->exists();

            if ($exists) {
                return response()->json(
                    [
                        'message' => 'Authorized user',
                        'user_id' => $user->id,
                        'is_premium' => $user->premium_expire_at > now() ? true : false,
                        'premium_expire_at' => $user->premium_expire_at,
                        'fcm_device_id' => $user->device_token,
                        'token_expire' => false
                    ]
                );
            }
        }

        return response()->json(['message' => 'Token not provided'], 400);
    }
}
