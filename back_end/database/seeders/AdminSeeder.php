<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AdminSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        User::create([
            'email' => 'bashar8531safi@gmail.com',
            'password' => Hash::make('admin123@@$$'),  // تأكد من تشفير كلمة المرور
            'role' => 'admin',
            'plan' => 'premium'
        ]);
    }
}
