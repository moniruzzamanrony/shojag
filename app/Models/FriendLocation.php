<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class FriendLocation extends Model
{
    protected $fillable = ['user_id', 'friend_id','latitude','longitude','label']; 

    public function friend()
    {
        return $this->belongsTo(FriendLocation::class);
    }
}
