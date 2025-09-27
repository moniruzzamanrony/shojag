<?php

namespace App\Http\Controllers\Api;
use Illuminate\Support\Facades\Auth;
class CentralLogicController extends BaseController
{



    public static function sendOtpSms($phone,$otp)
    {
        $messageBody ="Your OTP is " . $otp . " for Shojag App";
        $msisdn = $phone;
        $csmsId = "92340333";

        $params = [
            "api_token" => "1fsvlzdh-fzho7lkt-g8puiohz-3m1ykgvh-3trsjr8y",
            "sid" => "SUPREOXMASK",
            "msisdn" =>  $msisdn,
            "sms" => $messageBody,
            "csms_id" => $csmsId
        ];

        $url = "https://smsplus.sslwireless.com/api/v3/send-sms";
        $params = json_encode($params);
    
        $ch = curl_init(); // Initialize cURL
        curl_setopt($ch, CURLOPT_URL, $url);
        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, FALSE);
        curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, 2);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");
        curl_setopt($ch, CURLOPT_POSTFIELDS, $params);
        curl_setopt($ch, CURLOPT_HTTPHEADER, array(
            'Content-Type: application/json',
            'Content-Length: ' . strlen($params),
            'accept:application/json'
        ));

        $response = curl_exec($ch);
        curl_close($ch);

        return $response;
    }

    public static function authorizeToken($token,$user_id){
    if (!$token) {
        return response()->json(['error' => 'Unauthorized: No token provided'], 401);
    }
    $token = str_replace('Bearer ', '', $token);
    $user = Auth::guard('sanctum')->user();

    if (!$user || $user->id != $user_id) {
        return response()->json(['error' => 'Unauthorized: Invalid token or user mismatch'], 401);
    }
}

}
