<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\SoftDeletes;

use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;
    use SoftDeletes;
    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'first_name',
        'last_name',
        'type_id',
        'email',
        'phone',
        'password',
        'dob',
        'profile_pic',
        'hospital_agency',
        'fire_station',
        'address',
        'area_limit',
        'latitude',
        'longitude',
        'nid',
        'gender',
    ];

    protected $casts = [
        'type_id' => 'integer', // Ensure it's cast as an integer
    ];
    
    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }

    public function alert()
    {
        return $this->hasMany(Alert::class, 'user_id');
    }

    public function alertresponse()
    {
        return $this->hasMany(AlertResponse::class, 'responder_id');
    }

     // make for when any user delete himself then delete all alert response againet which alert created by him
    public function created_alert_response()
    {
        return $this->hasMany(AlertResponse::class, 'alert_id');
    }

    public function type()
    {
        return $this->belongsTo(Type::class);
    }

    public function police()
    {
        return $this->hasOne(Police::class);
    }

    public function fnf()
    {
        return $this->hasMany(Fnf::class, 'parent_id');
    }

    // when any user delete himself then delete fnf which other user added him
    public function fnfchild()
    {
        return $this->hasMany(Fnf::class, 'child_id');
    }

    public function payments()
    {
        return $this->hasMany(Payment::class);
    }

    public function userlocation()
    {
        return $this->hasOne(UserLocation::class, 'user_id');
    }

}
