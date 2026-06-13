<?php

namespace App\Filament\Resources\Users\Schemas;

use Filament\Forms\Components\DateTimePicker;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Components\Toggle;
use Filament\Schemas\Schema;

class UserForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextInput::make('email')
                    ->label('Email address')
                    ->email()
                    ->required(),
                DateTimePicker::make('email_verified_at'),
                TextInput::make('password')
                    ->password()
                    ->required(),
                Toggle::make('is_premium')
                    ->required(),
                TextInput::make('points')
                    ->required()
                    ->numeric()
                    ->default(0),
                Select::make('role')
                    ->options(['user' => 'User', 'admin' => 'Admin'])
                    ->default('user')
                    ->required(),
                Select::make('status')
                    ->options(['active' => 'Active', 'pinned' => 'Pinned', 'blocked' => 'Blocked'])
                    ->default('active')
                    ->required(),
                DateTimePicker::make('pinned_until'),
                DateTimePicker::make('last_login_at'),
                TextInput::make('failed_login_attempts')
                    ->required()
                    ->numeric()
                    ->default(0),
                DateTimePicker::make('trial_ends_at'),
                Select::make('plan')
                    ->options(['trial' => 'Trial', 'free' => 'Free', 'premium' => 'Premium'])
                    ->default('trial')
                    ->required(),
                DateTimePicker::make('last_seen'),
            ]);
    }
}
