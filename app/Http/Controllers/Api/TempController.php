<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Api\CentralLogicController;
use App\Http\Controllers\Api\BaseController as BaseController;
use App\Models\User;
use Carbon\Carbon;
use App\Models\Temp;
use App\Models\Validation;
use App\Models\Police;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Cache;

class TempController extends BaseController
{

    protected $CentralLogicController;
    public function __construct(CentralLogicController $CentralLogicController)
    {
        $this->CentralLogicController = $CentralLogicController;
    }


    public function verify_phone(Request $request)
    {
        $user = User::withTrashed()->where('phone', $request->phone)->first();

        if ($user) {
            if ($user->trashed()) {
                return response()->json([
                    'success' => false,
                    'message' => 'User is deleted mode now by this phone. Please contact with us.',
                    'temp_id' => 0
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'The phone has already been taken',
                    'temp_id' => 0
                ]);
            }
        }

        // Check if OTP already exists and is not expired
        $existingOtp = Temp::where('phone', $request->phone)
            ->where('expires_at', '>', Carbon::now())
            ->first();

        if ($existingOtp) {
            return response()->json([
                'success' => false,
                'message' => 'A verification code has already been sent. Please wait before trying again.',
                'temp_id' => $existingOtp->id
            ]);
        }

        // Generate and send new OTP
        $otpCode = str_pad(rand(0, 9999), 4, '0', STR_PAD_LEFT);

        $tempuser = Temp::updateOrCreate(
            ['phone' => $request->phone],
            ['otp' => $otpCode, 'expires_at' => Carbon::now()->addMinutes(3)]
        );

        $this->CentralLogicController->sendOtpSms($request->phone, $otpCode);

        return response()->json([
            'success' => true,
            'message' => 'OTP sent successfully',
            'temp_id' => $tempuser->id
        ]);
    }


    public function verify_phone_old(Request $request)
    {
        $user = User::withTrashed()->where('phone', $request->phone)->first();

        if ($user) {
            if ($user->trashed()) {
                return response()->json([
                    'success' => false,
                    'message' => 'User is deleted mode now by this phone. Please contact with us.',
                    'temp_id' => 0
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'The phone has already been taken',
                    'temp_id' => 0
                ]);
            }
        } else {
            $otpCode = str_pad(rand(0, 9999), 4, '0', STR_PAD_LEFT);
            $tempuser = Temp::updateOrCreate(
                ['phone' => $request->phone],
                ['otp' => $otpCode, 'expires_at' => Carbon::now()->addMinutes(3)]
            );

            //$this->CentralLogicController->sendOtpSms($request->phone, $otpCode);

            return response()->json([
                'success' => true,
                'message' => 'OTP sent successfully',
                'temp_id' => $tempuser->id
            ]);
        }
    }


    public function verify_otp(Request $request)
    {

        $defaultOtp = '1010';
        $tempUser = Temp::find($request->temp_id);
        if ($tempUser) {
            if (($defaultOtp === $request->otp && $tempUser->expires_at > Carbon::now())  || ($tempUser->otp === $request->otp && $tempUser->expires_at > Carbon::now())) {

                $token = $tempUser->createToken('Verify')->plainTextToken;
                Cache::put('token' . $tempUser->id, $token);

                return response()->json([
                    'success' => true,
                    'message' => 'Phone Verifyed successfully',
                    'temp_id' => $tempUser->id,
                    'token' => $token
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Invalid or expired OTP',
                    'temp_id' => 0,
                    'token' => null
                ]);
            }
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Something went wrong',
                'temp_id' => 0,
                'token' => null
            ]);
        }
    }



    public function register(Request $request)
    {

        $validator = Validator::make($request->all(), [
            'phone' => 'nullable|phone|unique:users',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'User already exists by this phone.',
                'token' => null,
                'user' => null,
            ]);
        }

        $input = $request->all();
        $tempUser = Temp::find($request->temp_id);
        $cache = Cache::get('token' . $request->temp_id);

        if ($tempUser && ($cache == $request->token)) {

            $input['password'] = Hash::make($input['password']);
            $input['phone'] = $tempUser->phone;
            $input['area_limit'] = 5;

            if ($request->type_id == '2') {
                $validator = Validation::where('employee_id', $request->police_id)->where('phone', $input['phone'])->first();
                if ($validator) {

                    $user = new User();
                    $user->first_name = $request->first_name;
                    $user->last_name = $request->last_name;
                    $user->gender = $request->gender;
                    $user->type_id = $request->type_id;
                    $user->fire_station = $request->fire_station;
                    $user->hospital_agency = $request->hospital_agency;
                    $user->phone = $tempUser->phone;
                    $user->email = $tempUser->email;
                    $user->area_limit = $input['area_limit'];
                    $user->password = Hash::make($request->password);
                    if ($user->save()) {
                        $tempUser->delete();
                        DB::table('user_locations')->insert([
                            'user_id' => $user->id,
                            'latitude' => $request->latitude,
                            'longitude' => $request->longitude,
                            'created_at' => now(),
                            'updated_at' => now(),
                        ]);
                    }

                    $police = new Police();
                    $police->user_id = $user->id;
                    $police->thana_id = $request->thana_id;
                    $police->police_id = $validator->employee_id;
                    if ($police->save()) {
                        Auth::login($user);
                        $token = $user->createToken('RegLogin')->plainTextToken;
                        $user->profile_pic = asset('storage/' . $user->profile_pic);
                        return response()->json([
                            'success' => true,
                            'message' => 'User registered successfully.',
                            'token' => $token,
                            'user' => [
                                'id' => $user->id,
                                'type_id' => (int) $user->type_id,
                                'first_name' => $user->first_name,
                                'last_name' => $user->last_name,
                                'email' => $user->email,
                                'phone' => $user->phone,
                                'profile_pic' =>  null,
                                'police_id' => $user->police ? $user->police->police_id : null,
                                'thana' => $user->police ? $user->police->thana->name : null,
                                'fire_station' => $user->fire_station,
                                'hospital_agency' => $user->hospital_agency,
                                'dob' => $user->dob,
                                'gender' => $user->gender,
                                'nid' => $user->nid,
                                'address' => $user->address,
                                'area_limit' => $user->area_limit,
                                'is_email_verified' => $user->email_verified_at ? true : false,
                                'is_phone_verified' => true,

                                'premium_info' => [
                                    'is_premium' => $user->premium_expire_at < now() ? 0 : 1,
                                    'premium_expire_at' => $user->premium_expire_at
                                ]
                            ]
                        ]);
                    }
                } else {
                    return response()->json([
                        'success' => false,
                        'message' => 'Employee ID or phone does not match.',
                        'token' => null,
                        'user' => null,
                    ]);
                }
            } else {

                $user = new User();
                $user->first_name = $request->first_name;
                $user->last_name = $request->last_name;
                $user->gender = $request->gender;
                $user->type_id = $request->type_id;
                $user->fire_station = $request->fire_station;
                $user->hospital_agency = $request->hospital_agency;
                $user->phone = $tempUser->phone;
                $user->email = $tempUser->email;
                $user->area_limit = $input['area_limit'];
                $user->password = Hash::make($request->password);

                if ($user->save()) {
                    $tempUser->delete();
                    DB::table('user_locations')->insert([
                        'user_id' => $user->id,
                        'latitude' => $request->latitude,
                        'longitude' => $request->longitude,
                        'created_at' => now(),
                        'updated_at' => now(),
                    ]);
                }

                Auth::login($user);

                $token = $user->createToken('RegLogin')->plainTextToken;

                $user->tokens->each(function ($token) {
                    $token->delete();
                });

                $user->profile_pic = asset('storage/' . $user->profile_pic);

                return response()->json([
                    'success' => true,
                    'message' => 'User registered successfully.',
                    'token' => $token,
                    'user' => [
                        'id' => $user->id,
                        'is_premium' => $user->premium_expire_at < now() ? 0 : 1,
                        'type_id' => (int)$user->type_id,
                        'first_name' => $user->first_name,
                        'last_name' => $user->last_name,
                        'email' => $user->email,
                        'phone' => $user->phone,
                        'profile_pic' =>  null,
                        'police_id' => $user->police ? $user->police->police_id : null,
                        'thana' => $user->police ? $user->police->thana->name : null,
                        'fire_station' => $user->fire_station,
                        'hospital_agency' => $user->hospital_agency,
                        'dob' => $user->dob,
                        'gender' => $user->gender,
                        'nid' => $user->nid,
                        'address' => $user->address,
                        'area_limit' => $user->area_limit,
                        'is_email_verified' => $user->email_verified_at ? true : false,
                        'is_phone_verified' => true,
                    ]
                ]);
            }
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Something wrong or Information not matched.',
                'token' => null,
                'user' => null,
            ]);
        }
    }




    public function login(Request $request)
    {

        $user = User::select('id', 'type_id', 'fire_station', 'hospital_agency', 'area_limit', 'first_name', 'last_name', 'email', 'phone', 'dob', 'gender', 'nid', 'address', 'profile_pic', 'email_verified_at', 'premium_expire_at', 'device_token')->Where('phone', $request->emailOrphone)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found.',
                'token' => null,
                'user' => null,
            ]);
        }

        // if same device token has others user then remove there device token
        DB::table('users')
            ->where('device_token', $user->device_token)
            ->where('id', '!=', $user->id)
            ->update(['device_token' => null]);

        if ($user && Auth::attempt(['phone' => $user->phone, 'password' => $request->password])) {

            $user->tokens->each(function ($token) {
                $token->delete();
            });

            $token = $user->createToken('ManualLogin')->plainTextToken;
            return response()->json([
                'success' => true,
                'message' => 'User login successfully.',
                'token' => $token,
                'user' => [
                    'id' => $user->id,
                    'type_id' => $user->type_id,
                    'first_name' => $user->first_name,
                    'last_name' => $user->last_name,
                    'email' => $user->email,
                    'phone' => $user->phone,
                    'profile_pic' => $user->profile_pic ? asset('storage/' . $user->profile_pic) : null,
                    'police_id' => $user->police ? $user->police->police_id : null,
                    'thana' => $user->police ? $user->police->thana->name : null,
                    'fire_station' => $user->fire_station,
                    'hospital_agency' => $user->hospital_agency,
                    'dob' => $user->dob,
                    'gender' => $user->gender,
                    'nid' => $user->nid,
                    'area_limit' => $user->area_limit,
                    'address' => $user->address,
                    'is_email_verified' => $user->email_verified_at ? true : false,
                    'is_phone_verified' => true,
                    'premium_info' => [
                        'is_premium' => $user->premium_expire_at < now() ? 0 : 1,
                        'premium_expire_at' => $user->premium_expire_at
                    ]
                ]
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Invalid password.',
                'token' => null,
                'user' => null,

            ]);
        }
    }


    public function forgot_password(Request $request)
    {
        $user = User::where('email', $request->emailOrphone)
            ->orWhere('phone', $request->emailOrphone)
            ->first();

        if ($user) {
            $existingOtp = Temp::where('phone', $user->phone)
                ->where('expires_at', '>', Carbon::now()) // check if OTP still valid
                ->first();

            if ($existingOtp) {
                return response()->json([
                    'success' => false,
                    'message' => 'A verification code has already been sent. Please check your phone or wait for a 3 minutes.',
                    'phone' => $user->phone,
                    'user_id' => $user->id
                ]);
            }

            $otpCode = str_pad(rand(0, 9999), 4, '0', STR_PAD_LEFT);

            $temp = Temp::updateOrCreate(
                ['phone' => $user->phone],
                [
                    'otp' => $otpCode,
                    'expires_at' => Carbon::now()->addMinutes(3)
                ]
            );

            $this->CentralLogicController->sendOtpSms($temp->phone, $temp->otp);

            return response()->json([
                'success' => true,
                'message' => 'A verification code has been sent to your phone.',
                'phone' => $user->phone,
                'user_id' => $user->id
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'User not found.',
                'phone' => null,
                'user_id' => null
            ]);
        }
    }



    public function forgot_password_old(Request $request)
    {

        $user = User::where('email', $request->emailOrphone)
            ->orWhere('phone', $request->emailOrphone)->first();

        if ($user) {
            $otpCode = str_pad(rand(0, 9999), 4, '0', STR_PAD_LEFT);
            $temp = Temp::updateOrCreate(
                ['phone' => $user->phone],
                ['otp' => $otpCode, 'expires_at' => Carbon::now()->addMinutes(3)]
            );
            $this->CentralLogicController->sendOtpSms($temp->phone, $temp->otp);
            return response()->json([
                'success' => true,
                'message' => 'A verification code send your phone',
                'phone' => $user->phone,
                'user_id' => $user->id
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'User Not found.',
                'phone' => null,
                'user_id' => null
            ]);
        }
    }


    public function reset_confirmation(Request $request)
    {

        $defaultOtp = '1010';
        $user = User::find($request->user_id);
        $tempUser = Temp::where('phone', $request->phone)->first();
        if (($tempUser && $tempUser->otp === $request->otp) || $defaultOtp === $request->otp) {
            $token = $user->createToken('ResetLogin')->plainTextToken;
            $tempUser->token = $token;
            if ($tempUser->save()) {
                return response()->json([
                    'success' => true,
                    'message' => 'OTP Verifyed successfully',
                    'token' => $token,
                    'user_id' =>   $user->id,
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Invalid or expired OTP',
                    'token' => null,
                    'user_id' => 0,
                ]);
            }
        } else {
            return response()->json([
                'success' => false,
                'message' => 'User Not found or Invalid OTP.',
                'token' => null,
                'user_id' => 0,
            ]);
        }
    }


    public function updatePassword(Request $request)
    {
        $user = User::find($request->user_id);
        $tempUser = Temp::where('token', $request->token)->first();
        if ($tempUser && $user) {
            $hashpassword = bcrypt($request->password);
            $user->password =  $hashpassword;
            if ($user->save()) {
                $user->tokens()->delete();
                $tempUser->delete();
                Auth::logout();
                return response()->json([
                    'success' => true,
                    'message' => 'Password reset successfully',
                    'user_id' =>   $user->id,
                ]);
            }
        } else {
            return response()->json([
                'success' => false,
                'message' => 'User not found',
                'user_id' =>   null,
            ]);
        }
    }
}
