<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
class Police extends Model
{
    use SoftDeletes;
    use HasFactory;
    protected $fillable = [
        'user_id','police_id','thana_id',
    ]; 

    protected $casts = [
        'user_id' => 'integer',
        'thana_id' => 'integer',
    ];
    
    public function police(){
        return $this->belongsTo(User::class);
    }

    public function thana(){
        return $this->belongsTo(Thana::class, 'thana_id');
}

}
