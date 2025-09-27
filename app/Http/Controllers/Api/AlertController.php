<?php

namespace App\Http\Controllers\Api;

use App\Services\FirebaseNotificationService;
use App\Models\Alert;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use App\Models\AlertResponse;
use Intervention\Image\Facades\Image;
use App\Jobs\SendAlertNotification;

class AlertController extends BaseController
{

    protected $firebaseService;
    public function __construct(FirebaseNotificationService $firebaseService)
    {
        $this->firebaseService = $firebaseService;
    }


    public function dashboard_alert(Request $request)
    {

        $user = User::find($request->user_id);

        if (!$user || !$user->userlocation) {
            return response()->json([
                'success' => false,
                'message' => 'User not found or location not available.',
                'data' => null
            ]);
        }

        $userLat = $user->userlocation->latitude;
        $userLong = $user->userlocation->longitude;
        $distance = !empty($user->area_limit) ? intval($user->area_limit) : 5; // in kilometers

        // Calculate bounding box range for latitude and longitude
        $latRange = [
            'min' => $userLat - ($distance / 111.32),
            'max' => $userLat + ($distance / 111.32),
        ];
        $longRange = [
            'min' => $userLong - ($distance / (111.32 * cos(deg2rad($userLat)))),
            'max' => $userLong + ($distance / (111.32 * cos(deg2rad($userLat)))),
        ];

        // Active alerts nearby
        $active_list = Alert::with(['category:id,name', 'incident:id,title_en', 'user:id,first_name,last_name,phone'])
            ->select(
                'id',
                'user_id',
                'category_ids',
                'custom_incident',
                'address',
                'geo_address',
                'incident_id',
                'description',
                'latitude',
                'longitude',
                'image',
                'status',
                'created_at',
                'updated_at'
            )
            ->selectRaw("(6371 * acos(cos(radians(?)) * cos(radians(latitude)) * 
                      cos(radians(longitude) - radians(?)) + sin(radians(?)) * 
                      sin(radians(latitude)))) AS distance", [$userLat, $userLong, $userLat])
            ->whereBetween('latitude', [$latRange['min'], $latRange['max']])
            ->whereBetween('longitude', [$longRange['min'], $longRange['max']])
            ->where('status', 1)
            ->where('category_ids', 'LIKE', '%' . $user->type_id . '%')
            ->having('distance', '<=', $distance)
            ->orderBy($request->sort_by == 'distance' ? 'distance' : 'created_at', $request->sort_by == 'distance' ? 'asc' : 'desc')
            ->get();

        // Closed alerts nearby
        $close_list = Alert::with(['category:id,name', 'incident:id,title_en', 'user:id,first_name,last_name,phone'])->select(
            'id',
            'user_id',
            'category_ids',
            'custom_incident',
            'address',
            'geo_address',
            'incident_id',
            'description',
            'latitude',
            'longitude',
            'image',
            'status',
            'created_at',
            'updated_at'
        )
            ->selectRaw("(6371 * acos(cos(radians(?)) * cos(radians(latitude)) * 
                      cos(radians(longitude) - radians(?)) + sin(radians(?)) * 
                      sin(radians(latitude)))) AS distance", [$userLat, $userLong, $userLat])
            ->whereBetween('latitude', [$latRange['min'], $latRange['max']])
            ->whereBetween('longitude', [$longRange['min'], $longRange['max']])
            ->where('status', 3)
            ->where('category_ids', 'LIKE', '%' . $user->type_id . '%')
            ->having('distance', '<=', $distance)
            ->orderBy($request->sort_by == 'distance' ? 'distance' : 'created_at', $request->sort_by == 'distance' ? 'asc' : 'desc')
            ->get();

        // Alerts created by the user
        $my_list = Alert::with(['category:id,name', 'incident:id,title_en', 'user:id,first_name,last_name,phone'])
            ->select(
                'id',
                'user_id',
                'category_ids',
                'custom_incident',
                'address',
                'geo_address',
                'incident_id',
                'description',
                'latitude',
                'longitude',
                'image',
                'status',
                'created_at',
                'updated_at'
            )
            ->selectRaw("(6371 * acos(cos(radians(?)) * cos(radians(latitude)) * 
                      cos(radians(longitude) - radians(?)) + sin(radians(?)) * 
                      sin(radians(latitude)))) AS distance", [$userLat, $userLong, $userLat])
            ->where('user_id', $user->id)
            ->orderBy($request->sort_by == 'distance' ? 'distance' : 'created_at', $request->sort_by == 'distance' ? 'asc' : 'desc')
            ->get();

        // Alerts the user has responded to
        $responses_ids = DB::table('alert_responses')
            ->where('responder_id', $user->id)
            ->pluck('alert_id')
            ->toArray();

        $responded_list = [];
        if (!empty($responses_ids)) {
            $responded_list = Alert::with(['category:id,name', 'incident:id,title_en', 'user:id,first_name,last_name,phone'])
                ->select(
                    'id',
                    'user_id',
                    'category_ids',
                    'custom_incident',
                    'address',
                    'geo_address',
                    'incident_id',
                    'description',
                    'latitude',
                    'longitude',
                    'image',
                    'status',
                    'created_at',
                    'updated_at'
                )
                ->selectRaw("(6371 * acos(cos(radians(?)) * cos(radians(latitude)) * 
                          cos(radians(longitude) - radians(?)) + sin(radians(?)) * 
                          sin(radians(latitude)))) AS distance", [$userLat, $userLong, $userLat])
                ->whereIn('id', $responses_ids)
                ->orderBy($request->sort_by == 'distance' ? 'distance' : 'created_at', $request->sort_by == 'distance' ? 'asc' : 'desc')
                ->get();
        }

        // Helper method to map alert list
        $mapAlerts = function ($alerts) {
            return $alerts->map(function ($alert) {
                $userName = $alert->user ? $alert->user->first_name . ' ' . $alert->user->last_name : 'N/A';
                return [
                    'id' => $alert->id,
                    'user_id' => $alert->user_id,
                    'user_name' => $userName,
                    'user_phone' => $alert->user->phone ?? 'N/A',
                    'category_ids' => $alert->category_ids,
                    'incident_title' => $alert->incident->title_en ?? $alert->custom_incident,
                    'description' => $alert->description,
                    'latitude' => $alert->latitude,
                    'longitude' => $alert->longitude,
                    'distance' => doubleval($alert->distance ?? 0),
                    'address' => $alert->address,
                    'geo_address' => $alert->geo_address,
                    'image' => $alert->image ? asset('storage/' . $alert->image) : null,
                    'status' => $alert->status,
                    'created_at' => $alert->created_at,
                    'updated_at' => $alert->updated_at,
                ];
            });
        };

        return response()->json([
            'success' => true,
            'message' => 'Alerts retrieved successfully.',
            'active_list' => $mapAlerts($active_list),
            'close_list' => $mapAlerts($close_list),
            'responded_list' => $mapAlerts(collect($responded_list)),
            'my_list' => $mapAlerts($my_list),
        ]);
    }


    public function active_alerts(Request $request)
    {
        $user = User::find($request->user_id);

        if (!$user || !$user->userlocation->latitude || !$user->userlocation->longitude) {
            return response()->json([
                'success' => false,
                'message' => 'User not found or location not available.',
                'data' => null
            ]);
        }

        $userLat = $user->userlocation->latitude;
        $userLong = $user->userlocation->longitude;

        if (!empty($user->area_limit)) {
            $distance = intval($user->area_limit);
        } else {
            $distance = 5; // in kilometers
        }

        // Calculate bounding box for the distance
        $latRange = [
            'min' => $userLat - ($distance / 111.32),
            'max' => $userLat + ($distance / 111.32),
        ];
        $longRange = [
            'min' => $userLong - ($distance / (111.32 * cos(deg2rad($userLat)))),
            'max' => $userLong + ($distance / (111.32 * cos(deg2rad($userLat)))),
        ];

        $alerts = Alert::with([
            'category:id,name',
            'incident:id,title_en',
            'user:id,first_name,last_name,phone'
        ])
            ->select(
                'id',
                'user_id',
                'category_ids',
                'custom_incident',
                'address',
                'geo_address',
                'incident_id',
                'description',
                'latitude',
                'longitude',
                'image',
                'status',
                'created_at',
                'updated_at'
            )
            ->whereBetween('latitude', [$latRange['min'], $latRange['max']])
            ->whereBetween('longitude', [$longRange['min'], $longRange['max']])

            ->where('status', 1)->where('category_ids', 'LIKE', '%' . $user->type_id . '%')

            ->selectRaw("(6371 * acos(cos(radians(?)) * cos(radians(latitude)) * 
            cos(radians(longitude) - radians(?)) + sin(radians(?)) * 
            sin(radians(latitude)))) AS distance", [$userLat, $userLong, $userLat])
            ->having('distance', '<=', $distance);

        if ($request->sort_by == 'distance') {
            $alerts = $alerts->orderBy('distance', 'asc');
        } else {
            $alerts = $alerts->orderBy('created_at', 'desc');
        }

        $alerts = $alerts->paginate(10);

        // Map the alerts to the desired response format
        $mappedAlerts = $alerts->getCollection()->map(function ($alert) {
            $userName = $alert->user ? $alert->user->first_name . ' ' . $alert->user->last_name : 'N/A';
            return [
                'id' => $alert->id,
                'user_id' => $alert->user_id,
                'user_name' => $userName,
                'user_phone' =>  $alert->user->phone ?? 'N/A',
                'category_ids' => $alert->category_ids,
                'incident_title' => $alert->incident->title_en ?? $alert->custom_incident,
                'description' => $alert->description,
                'latitude' => $alert->latitude,
                'longitude' => $alert->longitude,
                'distance' => doubleval($alert->distance), // convert to km $alert->distance,
                'address' => $alert->address,
                'geo_address' => $alert->geo_address,
                'image' => $alert->image ? asset('storage/' . $alert->image) : null,
                'status' => $alert->status,
                'created_at' => $alert->created_at,
                'updated_at' => $alert->updated_at,
            ];
        });

        $response = [
            'success' => true,
            'message' => 'Alerts retrieved successfully.',
            'data' => $mappedAlerts,
            'pagination' => [
                'total' => $alerts->total(),
                'current_page' => $alerts->currentPage(),
                'last_page' => $alerts->lastPage(),
                'per_page' => $alerts->perPage(),
                'next_page_url' => $alerts->nextPageUrl(),
                'prev_page_url' => $alerts->previousPageUrl(),
            ],
        ];

        return response()->json($response);
    }




    public function responded_alerts(Request $request)
    {

        $user = User::find($request->user_id);
        if (!$user || !$user->userlocation->latitude || !$user->userlocation->longitude) {
            return response()->json([
                'success' => false,
                'message' => 'User not found or location not available.',
                'data' => null
            ]);
        }

        // Get response IDs and handle empty case
        $responses_ids = DB::table('alert_responses')
            ->where('responder_id', $request->user_id)
            ->select('alert_id')
            ->pluck('alert_id')
            ->toArray();

        // If no responses found, return early
        if (empty($responses_ids)) {
            return response()->json([
                'success' => true,
                'message' => 'No alerts found for this user.',
                'data' => null
            ]);
        }

        $userLat = $user->userlocation->latitude;
        $userLong = $user->userlocation->longitude;

        // Build the query with proper error handling
        $alerts = Alert::with([
            'category:id,name',
            'incident:id,title_en',
            'user:id,first_name,last_name,phone'
        ])
            ->whereIn('id', $responses_ids)
            ->select(
                'id',
                'user_id',
                'category_ids',
                'address',
                'geo_address',
                'incident_id',
                'description',
                'latitude',
                'longitude',
                'custom_incident',
                'image',
                'status',
                'created_at',
                'updated_at'
            )
            ->selectRaw(
                DB::raw("(6371 * acos(cos(radians(?)) * cos(radians(latitude)) * 
            cos(radians(longitude) - radians(?)) + sin(radians(?)) * 
            sin(radians(latitude)))) AS distance"),
                [$userLat, $userLong, $userLat]
            );

        // Apply sorting
        if ($request->sort_by == 'distance') {
            $alerts = $alerts->orderBy('distance', 'asc');
        } else {
            $alerts = $alerts->orderBy('created_at', 'desc'); // Changed to desc to show newest first
        }

        // Get paginated results
        $alerts = $alerts->paginate(10);
        // Map the alerts to the desired response format
        $mappedAlerts = $alerts->getCollection()->map(function ($alert) use ($userLat, $userLong) {
            $userName = $alert->user ? $alert->user->first_name . ' ' . $alert->user->last_name : 'N/A';

            // Calculate the distance using the Haversine formula
            $distance = $this->haversineGreatCircleDistance($userLat, $userLong, $alert->latitude, $alert->longitude);

            return [
                'id' => $alert->id,
                'user_id' => $alert->user_id,
                'user_name' => $userName,
                'user_phone' =>  $alert->user->phone ?? 'N/A',
                'category_ids' => $alert->category_ids,
                'incident_title' => $alert->incident->title_en ?? $alert->custom_incident,
                'description' => $alert->description,
                'latitude' => $alert->latitude,
                'longitude' => $alert->longitude,
                'distance' => $distance,
                'address' => $alert->address,
                'geo_address' => $alert->geo_address,
                'image' => $alert->image ? asset('storage/' . $alert->image) : null,
                'status' => $alert->status,
                'created_at' => $alert->created_at,
                'updated_at' => $alert->updated_at,
            ];
        });

        $response = [
            'success' => true,
            'message' => 'Alerts retrieved successfully.',
            'data' => $mappedAlerts,
            'pagination' => [
                'total' => $alerts->total(),
                'current_page' => $alerts->currentPage(),
                'last_page' => $alerts->lastPage(),
                'per_page' => $alerts->perPage(),
                'next_page_url' => $alerts->nextPageUrl(),
                'prev_page_url' => $alerts->previousPageUrl(),
            ],
        ];

        return response()->json($response);
    }


    public function closed_alerts(Request $request)
    {
        $user = User::find($request->user_id);
        if (!$user || !$user->userlocation->latitude || !$user->userlocation->longitude) {
            return response()->json([
                'success' => false,
                'message' => 'User not found or location not available.',
                'data' => null
            ]);
        }

        $userLat = $user->userlocation->latitude;
        $userLong = $user->userlocation->longitude;

        if (!empty($user->area_limit)) {
            $distance = intval($user->area_limit);
        } else {
            $distance = 5; // in kilometers
        }

        $alerts = Alert::with([
            'category:id,name',
            'incident:id,title_en',
            'user:id,first_name,last_name'
        ])->selectRaw("id, user_id, category_ids, address, geo_address, incident_id, 'custom_incident',
            description, latitude, longitude, image, status, created_at, updated_at,
            (6371 * acos(cos(radians(?)) * cos(radians(latitude)) * 
            cos(radians(longitude) - radians(?)) + sin(radians(?)) * 
            sin(radians(latitude)))) AS distance", [$userLat, $userLong, $userLat])
            ->having('distance', '<=', $distance)
            ->where('status', 3)->where('category_ids', 'LIKE', '%' . $user->type_id . '%');

        if ($request->sort_by == 'distance') {
            $alerts = $alerts->orderBy('distance', 'asc');
        } else {
            $alerts = $alerts->orderBy('created_at', 'desc');
        }
        $alerts = $alerts->paginate(10);

        // Map the alerts to the desired response format
        $mappedAlerts = $alerts->getCollection()->map(function ($alert) {
            $userName = $alert->user ? $alert->user->first_name . ' ' . $alert->user->last_name : 'N/A';
            return [
                'id' => $alert->id,
                'user_id' => $alert->user_id,
                'user_name' => $userName,
                'user_phone' =>  $alert->user->phone ?? 'N/A',
                'category_ids' => $alert->category_ids,
                'incident_title' => $alert->incident->title_en ?? $alert->custom_incident,
                'description' => $alert->description,
                'latitude' => $alert->latitude,
                'longitude' => $alert->longitude,
                'distance' => doubleval($alert->distance), // convert to km $alert->distance,
                'address' => $alert->address,
                'geo_address' => $alert->geo_address,
                'image' => $alert->image ? asset('storage/' . $alert->image) : null,
                'status' => $alert->status,
                'created_at' => $alert->created_at,
                'updated_at' => $alert->updated_at,
            ];
        });

        $response = [
            'success' => true,
            'message' => 'Alerts retrieved successfully.',
            'data' => $mappedAlerts,
            'pagination' => [
                'total' => $alerts->total(),
                'current_page' => $alerts->currentPage(),
                'last_page' => $alerts->lastPage(),
                'per_page' => $alerts->perPage(),
                'next_page_url' => $alerts->nextPageUrl(),
                'prev_page_url' => $alerts->previousPageUrl(),
            ],
        ];

        return response()->json($response);
    }



    public function my_alerts(Request $request)
    {
        $user = User::find($request->user_id);
        if (!$user || !$user->userlocation->latitude || !$user->userlocation->longitude) {
            return response()->json([
                'success' => false,
                'message' => 'User not found or location not available.',
                'data' => null
            ]);
        }

        $userLat = $user->userlocation->latitude;
        $userLong = $user->userlocation->longitude;

        // Calculate distance using Haversine formula in query
        $alerts = Alert::with([
            'category:id,name',
            'incident:id,title_en',
            'user:id,first_name,last_name,phone'
        ])
            ->select('id', 'user_id', 'category_ids', 'address', 'geo_address', 'incident_id', 'description', 'latitude', 'longitude', 'custom_incident', 'image', 'status', 'created_at', 'updated_at')
            ->selectRaw(
                "(6371 * acos(cos(radians(?)) * cos(radians(latitude)) * 
            cos(radians(longitude) - radians(?)) + sin(radians(?)) * 
            sin(radians(latitude)))) AS distance",
                [$userLat, $userLong, $userLat]
            )
            ->where('user_id', $request->user_id);

        // Apply sorting based on the 'sort_by' parameter
        if ($request->sort_by == 'distance') {
            $alerts = $alerts->orderBy('distance', 'asc');
        } else {
            $alerts = $alerts->orderBy('created_at', 'desc');
        }

        // Paginate the results
        $alerts = $alerts->paginate(10);

        // Map the alerts to the desired response format
        $mappedAlerts = $alerts->getCollection()->map(function ($alert) {
            $userName = $alert->user ? $alert->user->first_name . ' ' . $alert->user->last_name : 'N/A';

            return [
                'id' => $alert->id,
                'user_id' => $alert->user_id,
                'user_name' => $userName,
                'user_phone' => $alert->user->phone ?? 'N/A',
                'category_ids' => $alert->category_ids,
                'incident_title' => $alert->incident->title_en ?? $alert->custom_incident,
                'description' => $alert->description,
                'latitude' => $alert->latitude,
                'longitude' => $alert->longitude,
                'distance' => round($alert->distance, 2), // Distance in kilometers, rounded to 2 decimal places
                'address' => $alert->address,
                'geo_address' => $alert->geo_address,
                'image' => $alert->image ? asset('storage/' . $alert->image) : null,
                'status' => $alert->status,
                'created_at' => $alert->created_at,
                'updated_at' => $alert->updated_at,
            ];
        });

        $response = [
            'success' => true,
            'message' => 'Alerts retrieved successfully.',
            'data' => $mappedAlerts,
            'pagination' => [
                'total' => $alerts->total(),
                'current_page' => $alerts->currentPage(),
                'last_page' => $alerts->lastPage(),
                'per_page' => $alerts->perPage(),
                'next_page_url' => $alerts->nextPageUrl(),
                'prev_page_url' => $alerts->previousPageUrl(),
            ],
        ];

        return response()->json($response);
    }


    public function distanceCalculator($fromLat, $fromLong, $toLat, $toLong)
    {
        $lat1 = deg2rad($fromLat);
        $lat2 = deg2rad($toLat);
        $lon1 = deg2rad($fromLong);
        $lon2 = deg2rad($toLong);

        $latitudeDistance = $lat1 - $lat2;
        $longitudeDistance = $lon1 - $lon2;
        $radiusOfTheEarth = 6371;

        $a = sin($latitudeDistance / 2) * sin($latitudeDistance / 2) +
            cos($lat1) * cos($lat2) *
            sin($longitudeDistance / 2) * sin($longitudeDistance / 2);
        $c = 2 * atan2(sqrt($a), sqrt(1 - $a));
        $distanceInKilometer = $radiusOfTheEarth * $c;
        return $distanceInKilometer;
    }



    public function all_active_alert(Request $request)
    {
        $order_by = $request->sort_by;

        $user = User::find($request->user_id);
        if (!$user || !$user->userlocation->latitude || !$user->userlocation->longitude) {
            return response()->json([
                'success' => false,
                'message' => 'User not found or location not available.',
                'user_latitude' => null,
                'user_longitude' => null,
                'data' => null,
            ]);
        }

        $userLat = $user->userlocation->latitude;
        $userLong = $user->userlocation->longitude;

        if (!empty($user->area_limit)) {
            $distance = intval($user->area_limit);
        } else {
            $distance = 5; // in kilometers
        }

        // Calculate bounding box for the distance
        $latRange = [
            'min' => $userLat - ($distance / 111.32),
            'max' => $userLat + ($distance / 111.32),
        ];
        $longRange = [
            'min' => $userLong - ($distance / (111.32 * cos(deg2rad($userLat)))),
            'max' => $userLong + ($distance / (111.32 * cos(deg2rad($userLat)))),
        ];

        $alerts = Alert::with([
            'category:id,name',
            'incident:id,title_en,incident_category_id',
            'incident.incidentcategory:id,name_en',
            'user:id,first_name,last_name,phone'
        ])
            ->select(
                'id',
                'user_id',
                'category_ids',
                'address',
                'geo_address',
                'custom_incident',
                'incident_id',
                'description',
                'latitude',
                'longitude',
                'image',
                'status',
                'created_at',
                'updated_at'
            )

            ->whereBetween('latitude', [$latRange['min'], $latRange['max']])
            ->whereBetween('longitude', [$longRange['min'], $longRange['max']])
            ->where('status', 1)->where('category_ids', 'LIKE', '%' . $user->type_id . '%')
            ->selectRaw("
            (6371 * acos(cos(radians(?)) * cos(radians(latitude)) * 
            cos(radians(longitude) - radians(?)) + sin(radians(?)) * 
            sin(radians(latitude)))) AS distance", [$userLat, $userLong, $userLat])
            ->having('distance', '<=', $distance);

        if ($request->sort_by == 'distance') {
            $alerts = $alerts->orderBy('distance', 'asc');
        } else {
            $alerts = $alerts->orderBy('created_at', 'desc');
        }

        $alerts = $alerts->get();
        $mappedAlerts = $alerts->map(function ($alert) {
            $userName = $alert->user ? $alert->user->first_name . ' ' . $alert->user->last_name : 'N/A';
            $incidentCategoryName = $alert->incident ? $alert->incident->incidentcategory->name_en : 'Other';
            return [
                'id' => $alert->id,
                'user_id' => $alert->user_id,
                'user_name' => $userName,
                'user_phone' => $alert->user->phone ?? 'N/A',
                'category_ids' => $alert->category_ids,
                'incident_title' => $alert->incident->title_en ?? $alert->custom_incident,
                'incident_category_name' => $incidentCategoryName,
                'description' => $alert->description,
                'latitude' => $alert->latitude,
                'longitude' => $alert->longitude,
                'distance' => doubleval($alert->distance),
                'address' => $alert->address,
                'geo_address' => $alert->geo_address,
                'image' => $alert->image ? asset('storage/' . $alert->image) : null,
                'status' => $alert->status,
                'created_at' => $alert->created_at,
                'updated_at' => $alert->updated_at,
            ];
        });

        if ($mappedAlerts->isNotempty()) {
            return response()->json([
                'success' => true,
                'message' => 'Alert retrieved successfully.',
                'user_latitude' => doubleval($userLat),
                'user_longitude' => doubleval($userLong),
                'data' => $mappedAlerts,
            ]);
        } else {
            return response()->json([
                'success' => true,
                'message' => 'Alert not found.',
                'user_latitude' => doubleval($user->userlocation->latitude),
                'user_longitude' => doubleval($user->userlocation->longitude),
                'data' => null,
            ]);
        }
    }


    public function all_alert(Request $request)
    {
        $user_id = $request->user_id;
        $alerts = Alert::whereIn('status', [1, 3])
            ->orderBy('status', 'asc')
            ->orderBy('created_at', 'desc')
            ->limit(5)
            ->get();

        $mappedAlerts = $alerts->map(function ($alert) {
            $userName = $alert->user ? $alert->user->first_name . ' ' . $alert->user->last_name : 'N/A';

            return [
                'id' => $alert->id,
                'user_id' => $alert->user_id,
                'user_name' => $userName,
                'user_phone' => $alert->user->phone ?? 'N/A',
                'category_ids' => $alert->category_ids,
                'incident_title' => $alert->incident->title ?? $alert->custom_incident,
                'description' => $alert->description,
                'latitude' => $alert->latitude,
                'longitude' => $alert->longitude,
                'address' => $alert->address,
                'geo_address' => $alert->geo_address,
                'image' => $alert->image ? asset('storage/' . $alert->image) : null,
                'status' => $alert->status,
                'created_at' => $alert->created_at,
                'updated_at' => $alert->updated_at,
            ];
        });

        return response()->json([
            'success' => true,
            'message' => 'Alerts retrieved successfully.',
            'data' => $mappedAlerts,
        ]);
    }




    public function close_alert(Request $request)
    {

        $Alert = DB::table('alerts')->where('id', $request->alert_id)->where('user_id', $request->user_id)
            ->update(['status' => 3]);
        if ($Alert) {
            return response()->json([
                'success' => true,
                'message' => 'Alert closed successfully.',
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Alert not closed.',
            ]);
        }
    }

    public function update_alert(Request $request)
    {

        $input = $request->except('alert_id');
        $Alert = DB::table('alerts')->where('id', $request->alert_id)->where('user_id', $request->user_id)
            ->update($input);
        if ($Alert) {
            return response()->json([
                'success' => true,
                'message' => 'Alert updated successfully.',
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Alert not updated.',
            ]);
        }
    }


    public function store_old(Request $request)
    {

        $ipAddress = $request->ip();
        $alertData = array_merge($request->all(), ['ip_address' => $ipAddress]);

        $existingAlert = DB::table('alerts')
            ->where('user_id', $request->user_id)->where('ip_address', $ipAddress)
            ->where('description', $request->input('description'))
            ->whereIn('status', [1, 2])
            ->where(function ($query) use ($request) {
                $query->where('incident_id', $request->input('incident_id'))
                    ->orWhere('custom_incident', $request->input('custom_incident'));
            })
            ->first();

        if ($existingAlert) {
            return response()->json([
                'success' => false,
                'message' => 'You already created the same incident earlier. Please close the previous one from My Alerts.',
            ]);
        }

        $alert = Alert::create($alertData);
        if ($alert) {

            if ($request->hasFile('image')) {
                $file = $request->file('image');
                $fileName = preg_replace('/[^A-Za-z0-9\_\-\.]/', '_', $file->getClientOriginalName());
                $uniqueFileName = time() . '_' . $fileName;

                // Resize the image
                $image = Image::make($file)
                    ->resize(512, 512, function ($constraint) {
                        $constraint->aspectRatio();
                        $constraint->upsize();
                    });

                $path = 'alert/' . $uniqueFileName;
                $image->save(storage_path('app/public/' . $path));
                $alert->image = $path;
                $alert->save();
            }

            $response = $this->firebaseService->sendNotification($alert);
            if ($response) {
                return response()->json([
                    'success' => true,
                    'message' => 'Alert created successfully.',
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Alert not created.',
                ]);
            }
        }

        return response()->json([
            'success' => false,
            'message' => 'Alert not created.',
        ]);
    }



    public function store(Request $request)
    {
        $ipAddress = $request->ip();
        $alertData = array_merge($request->all(), ['ip_address' => $ipAddress]);

        $existingAlert = DB::table('alerts')
            ->where('user_id', $request->user_id)
            ->where('ip_address', $ipAddress)
            ->where('description', $request->input('description'))
            ->whereIn('status', [1, 2])
            ->where(function ($query) use ($request) {
                $query->where('incident_id', $request->input('incident_id'))
                    ->orWhere('custom_incident', $request->input('custom_incident'));
            })
            ->first();

        if ($existingAlert) {
            return response()->json([
                'success' => false,
                'message' => 'You already created the same incident earlier. Please close the previous one from My Alerts.',
            ]);
        }

        $alert = Alert::create($alertData);
        if ($alert) {
            if ($request->hasFile('image')) {
                $file = $request->file('image');
                $fileName = preg_replace('/[^A-Za-z0-9\_\-\.]/', '_', $file->getClientOriginalName());
                $uniqueFileName = time() . '_' . $fileName;

                // Resize the image
                $image = Image::make($file)
                    ->resize(512, 512, function ($constraint) {
                        $constraint->aspectRatio();
                        $constraint->upsize();
                    });

                $path = 'alert/' . $uniqueFileName;
                $image->save(storage_path('app/public/' . $path));
                $alert->image = $path;
                $alert->save();
            }

            // Dispatch the notification job (async)
            SendAlertNotification::dispatch($alert);

            return response()->json([
                'success' => true,
                'message' => 'Alert created successfully.',
            ]);
        }

        return response()->json([
            'success' => false,
            'message' => 'Alert not created.',
        ]);
    }



    public function alert_response(Request $request)
    {

        $user =  DB::table('users')->find($request->responder_id);

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found.',
            ]);
        }

        $check = DB::table('alert_responses')
            ->where('alert_id', $request->alert_id)
            ->where(function ($query) {
                $query->where('responder_type', 2)
                    ->orWhere('responder_type', 3)
                    ->orWhere('responder_type', 4);
            })->first();


        // Validate against different responder types
        if ($check && $user->type_id == 2 && $check->responder_type == 2) {
            return response()->json([
                'success' => false,
                'message' => 'Another police officer has already responded.',
            ]);
        } elseif ($check && $user->type_id == 3 && $check->responder_type == 3) {
            return response()->json([
                'success' => false,
                'message' => 'Another fire brigade has already responded.',
            ]);
        } elseif ($check && $user->type_id == 4 && $check->responder_type == 4) {
            return response()->json([
                'success' => false,
                'message' => 'Another ambulance has already responded.',
            ]);
        }


        $response = AlertResponse::updateOrCreate(
            [
                'alert_id' => $request->alert_id,
                'responder_id' => $request->responder_id,
                'responder_type' => $user->type_id,
            ],
            [
                'message' => $request->message,
            ]
        );


        if ($response) {
            $response = $this->firebaseService->ResponseNotification($response);
            $responses = AlertResponse::where('alert_id', $request->alert_id)->get();
            if ($responses->isNotEmpty()) {
                return response()->json([
                    'success' => true,
                    'message' => 'Alert response retrieved successfully.',
                ]);
            }
        }
    }


    public function alert_detail(Request $request)
    {
        $user = User::find($request->requested_user_id);
        $alert = Alert::find($request->alert_id);
        if ($user && $alert) {
            $fromLat = $user->userlocation->latitude;
            $fromLong = $user->userlocation->longitude;
            $toLat = $alert->latitude;
            $toLong = $alert->longitude;
            $distanceInKilometer =  $this->distanceCalculator($fromLat, $fromLong, $toLat, $toLong);
        } else {

            return response()->json([
                'success' => false,
                'message' => 'User or Alert not found.',
                'alert' => null,
                'response_list' => [],
            ]);
        }

        if (!$alert) {
            return response()->json([
                'success' => false,
                'message' => 'Alert not found.',
                'alert' => null,
                'response_list' => [],
            ]);
        }

        $alertdata = [
            'id' => $alert->id,
            'user_id' => $alert->user_id,
            'user_name' => $alert->user ? ($alert->user->first_name . ' ' . $alert->user->last_name) : 'Unknown User',
            'user_phone' =>  $alert->user->phone ?? 'N/A',
            'category_ids' => $alert->category_ids,
            'incident_title' => $alert->incident->title_en ?? $alert->custom_incident,
            'description' => $alert->description,
            'latitude' => $alert->latitude,
            'longitude' => $alert->longitude,
            'distance' => $distanceInKilometer,
            'address' => $alert->address,
            'geo_address' => $alert->geo_address,
            'image' => $alert->image ? asset('storage/' . $alert->image) : null,
            'status' => $alert->status,
            'created_at' => $alert->created_at,
        ];

        $responses = AlertResponse::where('alert_id', $request->alert_id);
        if ($user->id != $alert->user_id) {
            if ($user->type_id == 1) {
                $responses->where('responder_type', 1);
            } elseif ($user->type_id == 3) {
                $responses->where('responder_type', 3);
            } elseif ($user->type_id == 4) {
                $responses->where('responder_type', 4);
            }
        }
        $responses = $responses->orderBy('created_at', 'desc')->get();

        if ($responses->isNotEmpty()) {
            // Prepare the data to return
            $data = $responses->map(function ($response) {
                return [
                    'responder_id' => $response->responder_id,
                    'responder_type' => $response->user->type_id,
                    'user_name' => $response->user ? ($response->user->first_name . ' ' . $response->user->last_name) : 'Unknown User',
                    'responder_lat' => doubleval($response->userlocation->latitude),
                    'responder_long' => doubleval($response->userlocation->longitude),
                    'location_updated_at' => $response->user->updated_at,
                    'profile_image' => $response->user && $response->user->profile_pic ? asset('storage/' . $response->user->profile_pic) : null,
                    'response_message' => $response->message,
                    'created_at' => $response->created_at,
                    'updated_at' => $response->updated_at
                ];
            });


            return response()->json([
                'success' => true,
                'message' => 'Alert response retrieved successfully.',
                'alert' =>  $alertdata,
                'response_list' => $data,
            ]);
        }

        return response()->json([
            'success' => true,
            'message' => 'No alert responses found.',
            'alert' => $alertdata,
            'response_list' => [],
        ]);
    }


    public function alert_delete(Request $request)
    {
        $Alert = DB::table('alerts')->where('id', $request->alert_id)->where('user_id', $request->user_id)->delete();
        if ($Alert) {
            return response()->json([
                'success' => true,
                'message' => 'Alert deleted successfully.',
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Alert not deleted or not found.',
            ]);
        }
    }

    public function show($id)
    {

        $alert = DB::table('alerts')->find($id)
            ->select('id', 'user_id', 'category_ids', 'address', 'geo_address', 'incident_id', 'description', 'latitude', 'longitude', 'image', 'status')->first();
        if ($alert) {
            return $this->sendResponse($alert, 'Alert retrieved successfully.');
        } else {
            return $this->sendError('Alert not found.');
        }
    }

    private function haversineGreatCircleDistance($latFrom, $lonFrom, $latTo, $lonTo, $earthRadius = 6371)
    {
        // Convert from degrees to radians
        $latFrom = deg2rad($latFrom);
        $lonFrom = deg2rad($lonFrom);
        $latTo = deg2rad($latTo);
        $lonTo = deg2rad($lonTo);

        // Haversine formula
        $latDelta = $latTo - $latFrom;
        $lonDelta = $lonTo - $lonFrom;

        $a = sin($latDelta / 2) * sin($latDelta / 2) +
            cos($latFrom) * cos($latTo) *
            sin($lonDelta / 2) * sin($lonDelta / 2);
        $c = 2 * atan2(sqrt($a), sqrt(1 - $a));

        return $earthRadius * $c; // returns distance in kilometers
    }

    public function response_delete(Request $request)
    {

        $request->validate([
            'alert_id' => 'required|integer',
            'responder_id' => 'required|integer',
        ]);

        $response = DB::table('alert_responses')->where('alert_id', $request->alert_id)
            ->where('responder_id', $request->responder_id)->delete();

        if ($response) {
            return response()->json([
                'success' => true,
                'message' => 'Alert response deleted successfully.',
            ]);
        } else {
            return response()->json([
                'success' => false,
                'message' => 'Alert response not found.',
            ]);
        }
    }
}
