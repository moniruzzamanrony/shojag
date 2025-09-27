<?php

namespace App\Http\Controllers\Api;

use App\Models\Incident;

class IncidentController extends BaseController
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $incidents = Incident::select('id', 'category_id', 'title_en', 'title_bn', 'tags')->get();
        if($incidents){
            return $this->sendResponse($incidents, 'Incidents retrieved successfully.');
        }else{
            return $this->sendError('Incidents not found.');
        }
    }

}
