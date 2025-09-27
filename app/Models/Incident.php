<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Incident extends Model
{
    use HasFactory;
    protected $fillable = ['category_id', 'title_en', 'title_bn', 'tags',
    ];

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function incidentcategory()
    {
        return $this->belongsTo(IncidentCategory::class,'incident_category_id');
    }
}


