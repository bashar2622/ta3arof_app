<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Prize extends Model
{
    public function getIconUrlAttribute($value)
    {
        return 'icons/prizes/'.$value; // ? asset('storage/icons/prizes/'.$value) : asset('assets/default_icon.png');
    }
}
