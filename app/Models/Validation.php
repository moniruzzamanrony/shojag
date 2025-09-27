<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Validation extends Model
{
    protected $fillable = [
         'name',
        'employee_id',
        'phone'
    ];
}
