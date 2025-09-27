<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Fnflocation extends Model
{

    protected $fillable = ['fnf_id','latitude','longitude','label']; 

    public function fnf()
    {
        return $this->belongsTo(Fnf::class);
    }

}
