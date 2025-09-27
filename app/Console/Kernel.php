<?php

namespace App\Console;

use Illuminate\Console\Scheduling\Schedule;
use Illuminate\Support\Facades\Log;
use Illuminate\Foundation\Console\Kernel as ConsoleKernel;

class Kernel extends ConsoleKernel
{
    protected $commands = [
        \App\Console\Commands\LocationUpdate::class,
    ];
    
    protected function schedule(Schedule $schedule)
    {

        $schedule->command('location:update --stop-when-empty') ->everyMinute()
        ->before(function () {
            Log::info('Queue worker is about to start.');
        })
        ->after(function () {
            Log::info('Queue worker has completed.');
        })
        ->onFailure(function () {
            Log::error('Queue worker failed.');
        });

    }

    protected function commands()
    {
        $this->load(__DIR__.'/Commands');

        require base_path('routes/console.php');
    }
}
