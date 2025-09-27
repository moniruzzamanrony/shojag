<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AdminController;

Route::middleware(['web', 'auth', 'is_admin'])
->group(function () {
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
Route::get('alert/{id?}', [AdminController::class, 'allalert'])->name('alert');
Route::get('alert-create', [AdminController::class, 'alertcreate'])->name('alert.cerate');
Route::get('alert-show/{id}', [AdminController::class, 'alertshow'])->name('alert.show');
Route::get('alert-edit/{id}', [AdminController::class, 'alertedit'])->name('alert.edit');
Route::delete('alert-destroy/{id}', [AdminController::class, 'alertdestroy'])->name('alert.destroy');
// alert report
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


