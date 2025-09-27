<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Testlocation extends Model
{
    protected $table = 'testlocations';
    protected $fillable = [
        'latitude',
        'longitude',
        'time',
        'message',
    ];
}
