<?php

namespace App\Events;

use Illuminate\Broadcasting\Channel;
use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Broadcasting\PresenceChannel;
use Illuminate\Support\Facades\Log;
use Illuminate\Broadcasting\PrivateChannel;
use Illuminate\Contracts\Broadcasting\ShouldBroadcast;
use Illuminate\Queue\SerializesModels;


class LocationUpdated implements ShouldBroadcast
{
    use InteractsWithSockets, SerializesModels;

    public $latitude;
    public $longitude;
    public $user_id;
    public $alert_id;

    public function __construct($latitude, $longitude, $user_id, $alert_id)
    {
        $this->latitude = $latitude;
        $this->longitude = $longitude;
        $this->user_id = $user_id;
        $this->alert_id = $alert_id;
    }

    public function broadcastOn()
    {
        // Broadcast to a specific channel for this alert ID
        Log::info("Broadcasting to Pusher on channel: location-tracking.alert.{$this->alert_id}");
        return new Channel('location-tracking.alert.' . $this->alert_id);
    }
}

