<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Temp;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Hash;
use Illuminate\Http\Request;

class UserController extends Controller
{


    public function register(Request $request)
    {

        $validator = Validator::make($request->all(),[
            'email' => 'nullable|email|unique:users',
        ]);

        if ($validator->fails()){
            return response()->json([
                'success' => false,
                'message' => 'Mail already exists.',
                'token' => null,
                'user' => null,
            ]);
        }

        $tempUser = Temp::find($request->temp_id);
        $cache = Cache::get('token' . $request->temp_id);

        if ($tempUser && ($cache == $request->token)) {
            $input = $request->all();
            $input['password'] = Hash::make($input['password']);
            $input['phone'] = $tempUser->phone;

            $location = DB::raw("ST_PointFromText('POINT($request->longitude $request->latitude)')");
            $input = $request->all();
            $input['location'] = $location;

            $user = User::create($input);
            if ($user) {
                $tempUser->delete();
            }
            Auth::login($user);
            $token = $user->createToken('MyApp')->plainTextToken;
            $user->profile_pic = asset('storage/' . $user->profile_pic);
            return response()->json([
                'success' => true,
                'message' => 'User register successfully.',
                'token' => $token,
                'user' => $user->only('id','type_id','first_name', 'last_name', 'email', 'phone', 'dob', 'gender', 'nid', 'address', 'profile_pic', 'email_verified_at', 'device_token'),
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Something went wrong',
                'token' => null,
                'user' => null,
            ]);
        }
    }


    public function login(Request $request)
    {

        $user = User::select('id','type_id','first_name', 'last_name', 'email', 'phone', 'dob','gender','nid','address', 'profile_pic', 'email_verified_at','device_token')->where('email', $request->emailOrphone)
            ->orWhere('phone', $request->emailOrphone)->first();

        if ($user && Auth::attempt(['email' => $user->email, 'password' => $request->password])) {
            $token = $user->createToken('MyApp')->plainTextToken;
            $user->profile_pic = asset('storage/' . $user->profile_pic);
            return response()->json([
                'success' => true,
                'message' => 'User login successfully.',
                'token' => $token,
                'user' => $user,
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => ' User Not found.',
                'token' => null,
                'user' => null,

            ]);
        }
    }



    public function update_profile(Request $request)
    {

        $User = User::find($request->user_id);
        $input = $request->all();
        $User->update($input);
        if ($User) {
            $User->profile_pic = asset('storage/' . $User->profile_pic);
            return $this->sendResponse($User, 'Profile updated successfully.');
        } else {
            return $this->sendError('Profile not updated.');
        }
    }

    public function update_password(Request $request)
    {

        if ($user = User::find($request->user_id)) {
            if (Hash::check($request->old_password, $user->password)) {
                $user->password = Hash::make($request->password);
                $user->save();
                $user->profile_pic = asset('storage/' . $user->profile_pic);
                return $this->sendResponse($user, 'Password updated successfully.');
            } else {
                return $this->sendError('Old password not matched.');
            }
        } else {
            return $this->sendError('User not found.');
        }
    }

    public function update_profile_pic(Request $request)
    {

        $request->validate([
            'profile_pic' => 'required|image|mimes:jpg,jpeg,png,webp|max:2048',
            'user_id' => 'required'
        ]);

        if ($user = User::find($request->user_id)) {
            $path = $request->file('profile_pic')->store('profile', 'public');
            $user->profile_pic = $path;
            if ($user->save()) {
                $user->profile_pic = asset('storage/' . $user->profile_pic);
                return $this->sendResponse($user, 'Password updated successfully.');
            } else {
                return $this->sendError('Profile not updated.');
            }
        } else {
            return $this->sendError('User not found.');
        }
    }

    public function update_userlocation(Request $request)
    {
        $user = User::find($request->user_id);
        if (!$user) {
            return $this->sendError('User not found.');
        }
    
        $location = DB::raw("ST_PointFromText('POINT($request->longitude $request->latitude)')");
        $input = $request->all();
        $input['location'] = $location;
    
        $user->update($input);
        if ($user) {
            $user->profile_pic = asset('storage/' . $user->profile_pic);
            return $this->sendResponse($user, 'Location updated successfully.');
        } else {
            return $this->sendError('Location not updated.');
        }
    }

    public function update_device_token(Request $request){
      
        $user = User::find($request->user_id);
        $user->device_token = $request->device_token;
       if($user->save()){
        return response()->json([
            'success' => true,
            'message' => 'Device token updated successfully.',
        ]);
       }else{
        return response()->json([
            'success' => false,
            'message' => 'Device token not updated.',
        ]);
       }
       
    }
}
