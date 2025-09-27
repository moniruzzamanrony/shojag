<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Friend extends Model
{
    use HasFactory;

    // Optional: define which attributes can be mass assigned
    protected $fillable = [
        'status',
        'sender_id',
        'receiver_id',
        'sender_latitude',
        'sender_longitude',
        'receiver_latitude',
        'receiver_longitude',
        'sender_share_status',
        'sender_time_limit',
        'receiver_share_status',
        'receiver_time_limit',
        'sender_message',
        'receiver_message',
        'sender_message_time',
        'receiver_message_time',
        'sender_location_updated_at',
        'receiver_location_updated_at',
    ];

    // Example relationship if you have User model
    public function sender()
    {
        return $this->belongsTo(User::class, 'sender_id');
    }

    public function receiver()
    {
        return $this->belongsTo(User::class, 'receiver_id');
    }

    public function userparent()
    {
        return $this->belongsTo(User::class,'sender_id');
    }

    public function userchild()
    {
        return $this->belongsTo(User::class,'receiver_id');
    }

    // waiting for delete or keep
    public function friendlocation()
    {
        return $this->hasMany(FriendLocation::class,);
    }

    public function senderlocation()
    {
        return $this->hasOne(UserLocation::class, 'user_id','sender_id');
    }

    public function receiverlocation()
    {
        return $this->hasOne(UserLocation::class, 'user_id','receiver_id');
    }

    public function senderaddresses()
    {
        return $this->hasMany(FriendLocation::class);
    }

    public function receiveraddresses()
    {
        return $this->hasMany(FriendLocation::class);
    }

   
}

