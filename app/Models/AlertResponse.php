<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class AlertResponse extends Model
{
    use SoftDeletes;
    protected $fillable = ['alert_id', 'responder_id','responder_type','message'];
    use HasFactory;

    public function alert()
    {
        return $this->belongsTo(Alert::class);
    }
    public function user()
    {
        return $this->belongsTo(User::class, 'responder_id');
    }

    public function userlocation()
    {
        return $this->hasOne(UserLocation::class, 'user_id', 'responder_id');
        
    }

    protected $casts = [
        'responder_id' => 'integer',
        'alert_id' => 'integer',
        'responder_type' => 'integer',
    ];
}
