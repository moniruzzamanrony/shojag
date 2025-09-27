<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Fnf extends Model
{
    
    protected $fillable = [
        'child_id',
        'parent_id',
        'latitude',
        'longitude',
    ];

    public function userchild()
    {
        return $this->belongsTo(User::class,'child_id');
    }

    public function userparent()
    {
        return $this->belongsTo(User::class,'parent_id');
    }

    public function fnflocation()
    {
        return $this->hasMany(Fnflocation::class);
    }

    public function userlocation()
    {
        return $this->hasOne(UserLocation::class, 'user_id','child_id');
    }

}
