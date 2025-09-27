<?php

namespace App\Services;

use GuzzleHttp\Client;
use App\Models\Alert;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Google\Client as GoogleClient;
use Carbon\Carbon;

class FirebaseNotificationService
{
    protected $httpClient;
    protected $serverKey;

    public function __construct()
    {
        $this->httpClient = new Client();
        $this->serverKey = config('services.fcm.server_key');
    }


    public function sendNotification($alert)
    {
        $creator_id =   $alert->user_id;
        $AlertLatitude = $alert->latitude;
        $AlertLongitude = $alert->longitude;
        $title = $alert->incident->title_en ?? $alert->custom_incident;
        $body = $alert->description;
        $distance = 5;
        $alert_id = strval($alert->id);
        $user_types = explode(',', $alert->category_ids);

        $data = [
            'notification_type' => 'new_alert',
            'value' => $alert_id,
        ];


        $deviceTokens = DB::table('users')
            ->join('user_locations', 'users.id', '=', 'user_locations.user_id')
            ->selectRaw(
                "users.id, users.type_id, users.area_limit, user_locations.latitude, user_locations.longitude, users.device_token, 
        (6371 * acos(cos(radians(?)) * cos(radians(user_locations.latitude)) * cos(radians(user_locations.longitude) - radians(?)) + 
        sin(radians(?)) * sin(radians(user_locations.latitude)))) AS distance",
                [$AlertLatitude, $AlertLongitude, $AlertLatitude]
            )


            ->whereIn('type_id', $user_types)
            ->where('users.id', '!=', $creator_id)
            ->whereNotNull('device_token')
            ->having("distance", "<", $distance)
            ->pluck('device_token')->toArray();

            
        $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';

        foreach ($deviceTokens as $deviceToken) {
            $notification = [
                'message' => [
                    'token' => $deviceToken,
                    'notification' => [
                        'title' => $title,
                        'body' => $body,
                        
                    ],
                    'data' => $data,

                    'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
                ],
            ];

            try {
                $response = $this->httpClient->post($url, [
                    'headers' => [
                        'Authorization' => 'Bearer ' . $this->getAccessToken(),
                        'Content-Type' => 'application/json',
                    ],
                    'json' => $notification,
                ]);
                Log::info('Notification sent to device token: ' . $deviceToken);
            } catch (\Exception $e) {
                Log::error('Failed to send notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
            }
        }
        return response()->json(['status' => 'Notifications sent']);
    }



    public function ResponseNotification($response)
    {

        $alert = Alert::find($response->alert_id);
        $name = $response->user->first_name . ' ' . $response->user->last_name ?? 'Unknown User';
        $header_title = $name . " " . 'responded your alert';
        $alertid = strval($alert->id);

        if (!empty($response->message)) {
            $message = $response->message;
        } else {
            $message = $alert->incident->title ?? $alert->custom_incident;
        }

        if ($alert && $alert->user->device_token) {
            $deviceToken = $alert->user->device_token;
            $data = [
                'notification_type' => 'responded_alert',
                'value' => $alertid,
            ];

            $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';
            $notification = [
                'message' => [
                    'token' => $deviceToken,
                    'notification' => [
                        'title' => $header_title,
                        'body' => $message,
                    ],
                    'data' => $data,

                    'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
                ],
            ];

            try {
                $response = $this->httpClient->post($url, [
                    'headers' => [
                        'Authorization' => 'Bearer ' . $this->getAccessToken(),
                        'Content-Type' => 'application/json',
                    ],
                    'json' => $notification,
                ]);
            } catch (\Exception $e) {
                Log::error('Failed to send notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
            }
            return response()->json(['status' => 'Notifications sent']);
        }
    }

    public function LocationShareRequest($fnf)
    {

        $deviceToken = $fnf->userchild->device_token;
        $sendername = $fnf->userparent->first_name . ' ' . $fnf->userparent->last_name;
        $fnf_id = strval($fnf->id);

        if ($deviceToken && $sendername) {

            $data = [
                'notification_type' => 'location_share_request',
                'value' => $fnf_id
            ];

            $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';
            $notification = [
                'message' => [
                    'token' => $deviceToken,
                    'notification' => [
                        'title' => 'You have a location share request from ' . $sendername,
                        'body' => 'Click here to share your location',
                    ],
                    'data' => $data,

                    'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
                ],
            ];

            try {
                $response = $this->httpClient->post($url, [
                    'headers' => [
                        'Authorization' => 'Bearer ' . $this->getAccessToken(),
                        'Content-Type' => 'application/json',
                    ],
                    'json' => $notification,
                ]);
                return true;
            } catch (\Exception $e) {
                Log::error('Failed to send notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
                return true;
            }
        } else {
            return true;
        }
    }



    public function LocationShareRequestFriend($friend, $is_sender)
    {

         if($is_sender){
            $friend_user_name = $friend->sender->first_name . ' ' . $friend->sender->last_name;
            $deviceToken = $friend->receiver->device_token;
            
         }else{
            $friend_user_name = $friend->receiver->first_name . ' ' . $friend->receiver->last_name;
            $deviceToken = $friend->sender->device_token;
         }

        $friend_id = strval($friend->id);
      
        if ($deviceToken &&  $friend_user_name) {

            $data = [
                'notification_type' => 'location_share_request',
                'value' =>  $friend_id
            ];

            $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';
            $notification = [
                'message' => [
                    'token' => $deviceToken,
                    'notification' => [
                        'title' => 'You have a location share request from ' .  $friend_user_name,
                        'body' => 'Click here to share your location',
                    ],
                    'data' => $data,

                    'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
                ],
            ];

            try {
                $response = $this->httpClient->post($url, [
                    'headers' => [
                        'Authorization' => 'Bearer ' . $this->getAccessToken(),
                        'Content-Type' => 'application/json',
                    ],
                    'json' => $notification,
                ]);
                return true;
            } catch (\Exception $e) {
                Log::error('Failed to send notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
                return true;
            }
        } else {
            return true;
        }
    }

   


    public function fnf_request_alert($parent_name, $child_user_id, $fnf)
    {

        $fnf_id = strval($fnf->id);
        $deviceToken = DB::table('users')->where('id', $child_user_id)->first()->device_token;
        $data = [
            'notification_type' => 'fnf_request_alert',
            'value' => $fnf_id
        ];

        $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';
        $notification = [
            'message' => [
                'token' => $deviceToken,
                'notification' => [
                    'title' => 'You have a FNF request from ' . $parent_name,
                    'body' => 'Click here to accept the request',
                ],
                'data' => $data,

                'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
            ],
        ];

        try {
            $response = $this->httpClient->post($url, [
                'headers' => [
                    'Authorization' => 'Bearer ' . $this->getAccessToken(),
                    'Content-Type' => 'application/json',
                ],
                'json' => $notification,
            ]);
            return true;
        } catch (\Exception $e) {
            Log::error('Failed to send notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
            return true;
        }
    }


    public function accept_fnf_notification($friend)
    {
        $fnf_id = strval($friend->id);
        $deviceToken = $friend->userparent->device_token;
        $child_user_name = $friend->userchild->first_name . ' ' . $friend->userchild->last_name;
        $data = [
            'notification_type' => 'fnf_accept_alert',
            'value' => $fnf_id
        ];



        $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';
        $notification = [
            'message' => [
                'token' => $deviceToken,
                'notification' => [
                    'title' => $child_user_name . ' accepted your FNF request',
                    'body' => 'Click here to check the details',
                ],
                'data' => $data,

                'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
            ],
        ];

        try {
            $response = $this->httpClient->post($url, [
                'headers' => [
                    'Authorization' => 'Bearer ' . $this->getAccessToken(),
                    'Content-Type' => 'application/json',
                ],
                'json' => $notification,
            ]);
            return true;
        } catch (\Exception $e) {
            Log::error('Failed to send accept fnf notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
            return true;
        }
    }

    public function location_share_status_update_notification($fnf)
    {

        $fnf_id = strval($fnf->id);
        $deviceToken = $fnf->userparent->device_token;
        $child_user_name = $fnf->userchild->first_name . ' ' . $fnf->userchild->last_name;

        $formattedDate = Carbon::parse($fnf->time_limit)->format('d-m-Y h:i:s A');

        if ($fnf->share_status === "unlimited") {
            $message = 'location shared with you';
        } elseif ($fnf->share_status === "limited") {
            $message = 'location shared with you until ' . $formattedDate;
        } else {
            $message = 'location shared permission stopped';
        }

        $data = [
            'notification_type' => 'location_share_status_update',
            'value' => $fnf_id
        ];

        $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';
        $notification = [
            'message' => [
                'token' => $deviceToken,
                'notification' => [
                    'title' => "Location permission status update",
                    'body' => $child_user_name . ' ' . $message,
                ],
                'data' => $data,

                'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
            ],
        ];

        try {
            $response = $this->httpClient->post($url, [
                'headers' => [
                    'Authorization' => 'Bearer ' . $this->getAccessToken(),
                    'Content-Type' => 'application/json',
                ],
                'json' => $notification,
            ]);
            return true;
        } catch (\Exception $e) {
            Log::error('Failed to send location share status update notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
            return true;
        }
    }


    public function location_share_status_update_notification_friend($friend, $is_sender)
    {

        $friend_id = strval($friend->id);

        if ($is_sender) {
            $deviceToken = $friend->receiver->device_token;
            $child_user_name = $friend->sender->first_name . ' ' . $friend->sender->last_name;
            $formattedDate = Carbon::parse($friend->sender->time_limit)->format('d-m-Y h:i:s A');
            if ($friend->sender_share_status === "unlimited") {
                $message = 'location shared with you';
            } elseif ($friend->sender_share_status === "limited") {
                $message = 'location shared with you until ' . $formattedDate;
            } else {
                $message = 'location shared permission stopped';
            }
        } else {
            $deviceToken = $friend->sender->device_token;
            $child_user_name = $friend->receiver->first_name . ' ' . $friend->receiver->last_name;
            $formattedDate = Carbon::parse($friend->receiver->time_limit)->format('d-m-Y h:i:s A');

            if ($friend->receiver_share_status === "unlimited") {
                $message = 'location shared with you';
            } elseif ($friend->receiver_share_status === "limited") {
                $message = 'location shared with you until ' . $formattedDate;
            } else {
                $message = 'location shared permission stopped';
            }
        }
        
        $data = [
            'notification_type' => 'location_share_status_update',
            'value' =>  $friend_id
        ];

        $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';
        $notification = [
            'message' => [
                'token' => $deviceToken,
                'notification' => [
                    'title' => "Location permission status update",
                    'body' => $child_user_name . ' ' . $message,
                ],
                'data' => $data,

                'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
            ],
        ];

        try {
            $response = $this->httpClient->post($url, [
                'headers' => [
                    'Authorization' => 'Bearer ' . $this->getAccessToken(),
                    'Content-Type' => 'application/json',
                ],
                'json' => $notification,
            ]);
            return true;
        } catch (\Exception $e) {
            Log::error('Failed to send location share status update notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
            return true;
        }
    }


    public function user_reach_fnflocation_notification($fnf, $fnf_location_label)
    {

        $fnf_id = strval($fnf->id);
        $deviceToken = $fnf->userparent->device_token;
        $child_user_name = $fnf->userchild->first_name . ' ' . $fnf->userchild->last_name;
        $data = [
            'notification_type' => 'user_reach_fnflocation',
            'value' => $fnf_id
        ];

        $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';

        $notification = [
            'message' => [
                'token' => $deviceToken,
                'notification' => [
                    'title' => $child_user_name . ' reached' . ' ' . $fnf_location_label,
                    'body' => 'At ' . now()->format('h:i A'),
                ],
                'data' => $data,

                'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
            ],
        ];

        try {
            $response = $this->httpClient->post($url, [
                'headers' => [
                    'Authorization' => 'Bearer ' . $this->getAccessToken(),
                    'Content-Type' => 'application/json',
                ],
                'json' => $notification,
            ]);
            return true;
        } catch (\Exception $e) {
            Log::error('Failed to send user reach fnflocation notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
            return true;
        }
    }


    public function user_reach_friendlocation_notification($friend,$is_sender,$fnf_location_label)
    {

        $friend_id = strval($friend->id);

        if ($is_sender) {
            $deviceToken = $friend->receiver->device_token;
            $child_user_name = $friend->sender->first_name . ' ' . $friend->sender->last_name;
            
        } else {
            $deviceToken = $friend->sender->device_token;
            $child_user_name = $friend->receiver->first_name . ' ' . $friend->receiver->last_name;
        }


        $data = [
            'notification_type' => 'user_reach_fnflocation',
            'value' =>  $friend_id
        ];

        $url = 'https://fcm.googleapis.com/v1/projects/' . config('services.fcm.project_id') . '/messages:send';

        $notification = [
            'message' => [
                'token' => $deviceToken,
                'notification' => [
                    'title' => $child_user_name . ' reached' . ' ' . $fnf_location_label,
                    'body' => 'At ' . now()->format('h:i A'),
                ],
                'data' => $data,

                'apns' => [
                        'payload' => [
                            'aps' => [
                                'sound' => 'default',
                            ],
                        ],
                    ],
            ],
        ];

        try {
            $response = $this->httpClient->post($url, [
                'headers' => [
                    'Authorization' => 'Bearer ' . $this->getAccessToken(),
                    'Content-Type' => 'application/json',
                ],
                'json' => $notification,
            ]);
            return true;
        } catch (\Exception $e) {
            Log::error('Failed to send user reach fnflocation notification to device token: ' . $deviceToken . '. Error: ' . $e->getMessage());
            return true;
        }
    }

    public function getAccessToken()
    {
        $keyFile = storage_path('app/json/file.json');
        $client = new GoogleClient();
        $client->setAuthConfig($keyFile);
        $client->addScope('https://www.googleapis.com/auth/firebase.messaging');
        return $client->fetchAccessTokenWithAssertion()['access_token'];
    }
}
