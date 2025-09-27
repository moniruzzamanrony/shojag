<?php
namespace App\Notifications;

use NotificationChannels\Fcm\FcmChannel;
use NotificationChannels\Fcm\FcmMessage;
use Illuminate\Notifications\Notification;

class Alert extends Notification
{
    public $alert;

    public function __construct($alert)
    {
        $this->alert = $alert;
    }

    public function via($notifiable)
    {
        return [FcmChannel::class];
    }

    public function toFcm($notifiable)
    {
        return FcmMessage::create()
            ->setTitle('New Alert Created')
            ->setBody($this->alert->message)
            ->setData(['alert_id' => $this->alert->id]);
    }
}
