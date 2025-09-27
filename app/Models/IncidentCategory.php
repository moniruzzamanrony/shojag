<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class IncidentCategory extends Model
{
    protected $fillable = ['name_en', 'name_bn'];

    public function incidents()
    {
        return $this->hasMany(Incident::class, 'inid');
    }
}
