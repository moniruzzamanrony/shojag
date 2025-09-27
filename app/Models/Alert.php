<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
class Alert extends Model
{
    use SoftDeletes;
    use HasFactory;
    protected $fillable = [
        'user_id',
        'category_ids',
        'incident_id',
        'description',
        'latitude',
        'custom_incident',
        'longitude',
        'address',
        'geo_address',
        'image',
        'status',
        'ip_address',
        'mac_address'
    ];

    protected $casts = [
        'user_id' => 'integer',
        'incident_id' => 'integer',
        'status' => 'integer',
        'latitude' => 'double',
        'longitude' => 'double',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function incident()
    {
        return $this->belongsTo(Incident::class);
    }

    public function responses()
    {
        return $this->hasMany(AlertResponse::class, 'responder_id');
    }

}
