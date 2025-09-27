<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;

class LocationUpdate extends Command
{
    protected $signature = 'location:update'; // This is the command signature
    protected $description = 'Update user locations';

    public function handle()
    {
        
        // Your logic to update locations
        $this->info('Location updated successfully!');
    }
}

