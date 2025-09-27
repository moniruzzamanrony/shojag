<?php

use Illuminate\Http\Request;
use App\Http\Controllers\Api\LocationController;
use App\Http\Controllers\Api\CategoryController;
use App\Http\Controllers\Api\CentralLogicController;
use App\Http\Controllers\Api\IncidentController;
use App\Http\Controllers\Api\AlertController;
use App\Http\Controllers\Api\TempController;
use App\Http\Controllers\Api\HomeController;
use App\Http\Controllers\Api\UserController;
use App\Http\Controllers\Api\FnFController;
use App\Http\Controllers\Api\FriendController;
use App\Http\Controllers\SslCommerzPaymentController;
use App\Http\Controllers\TestlocationController;
use Illuminate\Support\Facades\Route;


Route::controller(TempController::class)->group(function () {
    Route::post('/verify-phone', 'verify_phone')->name('verify.phone');
    Route::post('/verify-otp', 'verify_otp')->name('verify.otp');
    Route::post('/forgot-password', 'forgot_password')->name('forgot.password');
    Route::post('/confirm-reset-otp', 'reset_confirmation')->name('reset.confirmation');
    Route::post('/reset-password', 'updatePassword')->name('reset.password');
    Route::post('/login', 'login')->name('login');
    Route::post('/register', 'register')->name('register');
});


Route::get('/upgrade-plan', [SslCommerzPaymentController::class, 'upgradeplan']);
Route::post('/pay', [SslCommerzPaymentController::class, 'index']);
Route::post('/success', [SslCommerzPaymentController::class, 'success']);
Route::post('/fail', [SslCommerzPaymentController::class, 'fail']);
Route::post('/cancel', [SslCommerzPaymentController::class, 'cancel']);
Route::post('/ipn', [SslCommerzPaymentController::class, 'ipn']);

Route::controller(HomeController::class)->group(function () {
    Route::post('/thana', 'thana')->name('thana');
});

Route::post('/sendOtpSms', [CentralLogicController::class, 'sendOtpSms']);
Route::post('/authorize-user', [UserController::class, 'authorize_user'])->name('authorize_user');

Route::middleware('auth:sanctum')->group(function () {

    // waiting for remove
    Route::post('/update-location', [LocationController::class, 'updateLocation']);

    Route::post('/area-limit', [UserController::class, 'area_limit'])->name('area.limit');
    Route::post('/update-userlocation', [UserController::class, 'update_userlocation'])->name('update.userlocation');

    Route::post('/update-profile', [UserController::class, 'update_profile'])->name('update.profile');
    Route::post('/update-password', [UserController::class, 'update_password'])->name('update.password');
    Route::post('/update-profile-pic', [UserController::class, 'update_profile_pic'])->name('update.profile.pic');
    Route::post('/update-device-token', [UserController::class, 'update_device_token'])->name('update.device.token');

    Route::post('/app-feedback', [UserController::class, 'app_feedback'])->name('app.feedback');
    Route::post('/is-premium', [UserController::class, 'is_premium'])->name('is.premium');
    Route::get('/categories', [CategoryController::class, 'index'])->name('categories');
    Route::get('/incident', [IncidentController::class, 'index'])->name('incident');

    Route::post('/alert/create', [AlertController::class, 'store'])->name('alert');
    Route::post('/alert', [AlertController::class, 'show'])->name('alert.show');
    Route::post('/alert-delete', [AlertController::class, 'alert_delete'])->name('alert.delete');
    Route::post('/update-alert', [AlertController::class, 'update_alert'])->name('update.alert');
    Route::post('/close-alert', [AlertController::class, 'close_alert'])->name('close.alert');
    Route::post('/alert-response', [AlertController::class, 'alert_response'])->name('alert.response');
    Route::post('/response-delete', [AlertController::class, 'response_delete'])->name('response.delete');
    Route::post('/alert-detail', [AlertController::class, 'alert_detail'])->name('alert.detail');

    Route::get('/active-alerts', [AlertController::class, 'active_alerts'])->name('active.alerts');
    Route::get('/responded-alerts', [AlertController::class, 'responded_alerts'])->name('responded.alerts');
    Route::get('/closed-alerts', [AlertController::class, 'closed_alerts'])->name('closed.alerts');
    Route::get('/my-alerts', [AlertController::class, 'my_alerts'])->name('my.alerts');

    Route::get('/all-active-alert', [AlertController::class, 'all_active_alert'])->name('all.active.alert');
    Route::get('/all-alert', [AlertController::class, 'all_alert'])->name('all.alert');
    Route::post('/logout', [UserController::class, 'logout'])->name('logout');
    Route::post('/delete-account', [UserController::class, 'delete_account'])->name('delete.account');
    Route::post('/alert-report', [UserController::class, 'alert_report'])->name('alert.report');

    Route::post('/dashboard-alert', [AlertController::class, 'dashboard_alert'])->name('dashboard.alert');

    Route::post('/location-share-request', [UserController::class, 'location_share_request'])->name('location.share.request');
    Route::post('/location-share-status-fnf', [FnFController::class, 'location_share_status_fnf'])->name('location.share.status.fnf');

    // FnF Feature
    Route::post('/search-fnf', [FnFController::class, 'search_fnf'])->name('search.fnf');
    Route::post('/request-fnf', [FnFController::class, 'request_fnf'])->name('request.fnf');
    Route::post('/accept-fnf', [FnFController::class, 'accept_fnf'])->name('accept.fnf');
    Route::post('/reject-fnf', [FnFController::class, 'reject_fnf'])->name('reject.fnf');
    Route::post('/incoming-fnf', [FnFController::class, 'incoming_fnf'])->name('incoming.fnf');
    Route::post('/outgoing-fnf', [FnFController::class, 'outgoing_fnf'])->name('outgoing.fnf');
    Route::post('/fnf-detail', [FnFController::class, 'fnf_detail'])->name('fnf.detail');
    Route::post('/cancel-sent-fnf', [FnFController::class, 'cancel_sent_fnf'])->name('cancel.sent.fnf');
    Route::get('/fnf-list', [FnFController::class, 'fnf_list'])->name('fnf.list');
    Route::post('/delete-fnf', [FnFController::class, 'fnf_delete'])->name('delete.fnf');
    Route::post('/fnf-location-label-add', [FnFController::class, 'fnf_location_label_add'])->name('fnf.location.label.add');
    Route::post('/fnf-location-label-delete', [FnFController::class, 'fnf_location_label_delete'])->name('fnf.location.label.delete');

    // Friend Feature
    Route::post('/search-friend', [FriendController::class, 'search_friend'])->name('search.friend');
    Route::post('/request-friend', [FriendController::class, 'request_friend'])->name('request.friend');
    Route::post('/accept-friend-request', [FriendController::class, 'accept_friend_request'])->name('accept.friend.request');
    Route::post('/friend-detail', [FriendController::class, 'friend_detail'])->name('friend.detail');
    Route::get('/friend-list', [FriendController::class, 'friend_list'])->name('friend.list');
    //    for delete request,cancle request, delete friend
    Route::post('/delete-friend', [FriendController::class, 'delete_friend'])->name('delete.friend');

    Route::post('/friend-location-label-add', [FriendController::class, 'friend_location_label_add'])->name('friend.location.label.add');
    Route::post('/friend-location-label-delete', [FriendController::class, 'friend_location_label_delete'])->name('friend.location.label.delete');

    Route::post('/friend-message-update', [FriendController::class, 'friend_message_update'])->name('friend.message.update');

    Route::post('/friend-location-label-delete', [FriendController::class, 'friend_location_label_delete'])->name('friend.location.label.delete');

    Route::post('/location-share-status-friend', [FriendController::class, 'location_share_status_friend'])->name('location.share.status.friend');


    Route::post('/location-share-request-friend', [FriendController::class, 'location_share_request_friend'])->name('location.share.request.friend');
});



// routes/api.php
Route::apiResource('testlocation', TestlocationController::class);





Route::any('{any}', function (Request $request) {
    return response()->json([
        'error' => 'Invalid URL. Please check the endpoint and try again.',
    ], 404);
})->where('any', '.*');
