<?php

namespace Database\Seeders;

use App\Models\Interest;
use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class UserInterestSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $interests = Interest::all();

        // اختر مستخدمين عشوائيين
        $users = User::all();

        // اربطهم عشوائيًا
        $users->each(function ($user) use ($interests) {
            $user->interests()->attach(
                $interests->random(3)->pluck('id')->toArray() // اختيار 3 اهتمامات عشوائية
            );
        });
    }
}
