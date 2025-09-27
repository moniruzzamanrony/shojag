<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\PageController;
use App\Http\Controllers\PoliceAdminController;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\Auth\LoginController;
use App\Http\Controllers\Auth\PoliceLoginController;

Route::get('/', function () {
    return view('index');
});
 // New login routes
 Route::get('/shojagadmin/login', [LoginController::class, 'showLoginForm'])->name('login');
 Route::post('/shojagadmin/login', [LoginController::class, 'login']);

// Routes for police admin login
Route::prefix('policeadmin')->group(function () {
Route::get('/login', [PoliceLoginController::class, 'showLoginForm'])->name('policeadmin.login');
Route::post('/login', [PoliceLoginController::class, 'login'])->name('policeadmin.login.submit');
Route::post('/logout', [PoliceLoginController::class, 'logout'])->name('policeadmin.logout');

Route::get('/total-police', [PoliceAdminController::class, 'total_police'])->name('total.police');
Route::get('/active-police', [PoliceAdminController::class, 'active_police'])->name('active.police');
Route::get('/police-create', [PoliceAdminController::class, 'police_create'])->name('police.create');

Route::get('police/show/{id}', [PoliceAdminController::class, 'showPoliceDetails'])->name('police.show');
Route::get('alert/details/{id}', [PoliceAdminController::class, 'showAlertDetails'])->name('alert.details');

Route::get('/police-edit/{id}', [PoliceAdminController::class, 'police_edit'])->name('police.edit');
Route::post('/police-update/{id}', [PoliceAdminController::class, 'police_update'])->name('police.update');
Route::delete('/police-destroy/{id}', [PoliceAdminController::class, 'police_destroy'])->name('police.destroy');
Route::get('active-alert', [PoliceAdminController::class, 'active_alert'])->name('active.alert');
Route::get('closed-alert', [PoliceAdminController::class, 'closed_alert'])->name('closed.alert');
Route::get('/logout', [PoliceAdminController::class, 'policeadmin_logout'])->name('policeadmin.logout');

// bulk import
Route::get('/police-import', [PoliceAdminController::class, 'showImportForm'])->name('police.import.form');
Route::post('/police-bulk/import', [PoliceAdminController::class, 'importpoliceemployees'])->name('police.import');

Route::get('police/progress', function() {return response()->json(['progress' => session('csv_progress', 0)]);
})->name('police.progress');

});

Auth::routes();

Route::get('/dashboard', [HomeController::class, 'index'])->name('home');
Route::resource('pages', PageController::class);

// Add a fallback route for the old login URL to return 404
Route::get('/login', function() {
    abort(404);
});


Route::middleware(['auth'])->prefix('admin')->group(function () {
// users 
Route::get('users', [AdminController::class, 'user'])->name('users');
Route::get('users-create', [AdminController::class, 'create'])->name('users.create');
Route::get('users-show/{id}', [AdminController::class, 'show'])->name('users.show');
Route::get('users-edit/{id}', [AdminController::class, 'edit'])->name('users.edit');
Route::put('users-update/{id}', [AdminController::class, 'update'])->name('users.update');
Route::delete('users-destroy/{id}', [AdminController::class, 'destroy'])->name('users.destroy');
Route::get('user-type', [AdminController::class, 'user_type'])->name('user.type');
Route::get('user-fnf', [AdminController::class, 'user_fnf'])->name('user_fnf.index');
// alerts
Route::get('alert', [AdminController::class, 'allalert'])->name('alert');
Route::get('alert-create', [AdminController::class, 'alertcreate'])->name('alert.cerate');
Route::get('alert-show/{id}', [AdminController::class, 'alertshow'])->name('alert.show');
Route::get('alert-edit/{id}', [AdminController::class, 'alertedit'])->name('alert.edit');
Route::delete('alert-destroy/{id}', [AdminController::class, 'alertdestroy'])->name('alert.destroy');

// alert response report
Route::get('alert-response', [AdminController::class, 'alert_response'])->name('alert.response');
Route::get('alert-report', [AdminController::class, 'alert_report'])->name('alert.report');
//  app bug report
Route::get('rating', [AdminController::class, 'rating'])->name('rating');
Route::delete('rating-destroy/{id}', [AdminController::class, 'ratingdestroy'])->name('review.destroy');
// incident
Route::get('incident', [AdminController::class, 'incident'])->name('incident.index');
Route::get('/incident/{id}/edit', [AdminController::class, 'edit_incident'])->name('incident.edit');
Route::put('/incident/{id}', [AdminController::class, 'update_incident'])->name('incident.update');
// payment methood
Route::get('payment', [AdminController::class, 'payment'])->name('payment');
Route::delete('payment/{id}', [AdminController::class, 'payment'])->name('payment.destroy');
Route::get('payment-method', [AdminController::class, 'payment_method'])->name('payment_method.index');
Route::post('payment_method_update', [AdminController::class, 'payment_method_update'])->name('payment_method.update');

});


Route::get('/privacy-policy', function () {
    return view('privacy-policy');
});

Route::get('/terms-and-condition', function () {
    return view('terms-and-condition');
});

Route::get('/return-policy', function () {
    return view('return-policy');
});

Route::get('/child-safety-policy', function () {
    return view('child-safety-policy');
});

