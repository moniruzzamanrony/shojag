<?php

namespace App\Events;

use Illuminate\Broadcasting\Channel;
use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Broadcasting\PresenceChannel;
use Illuminate\Broadcasting\PrivateChannel;
use Illuminate\Contracts\Broadcasting\ShouldBroadcast;
use Illuminate\Queue\SerializesModels;

class ResponderLocationUpdated implements ShouldBroadcast
{
    use InteractsWithSockets, SerializesModels;

    public $latitude;
    public $longitude;
    public $responder_id;

    public function __construct($latitude, $longitude, $responder_id)
    {
        $this->latitude = $latitude;
        $this->longitude = $longitude;
        $this->responder_id = $responder_id;
    }

    public function broadcastOn()
    {
        return new Channel('responder-location');
    }

    public function broadcastAs()
    {
        return 'location.updated';
    }
}
