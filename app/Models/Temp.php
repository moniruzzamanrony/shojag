<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Laravel\Sanctum\HasApiTokens;
class Temp extends Model
{
    protected $fillable = ['phone', 'token', 'otp', 'expires_at'];
    
    use HasFactory;
    use HasApiTokens;
    
}
