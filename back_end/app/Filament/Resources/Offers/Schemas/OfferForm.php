<?php

namespace App\Filament\Resources\Offers\Schemas;

use Filament\Forms\Components\DateTimePicker;
use Filament\Forms\Components\FileUpload;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Components\Toggle;
use Filament\Schemas\Schema;

class OfferForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextInput::make('title')
                    ->required(),
                TextInput::make('subtitle'),
                FileUpload::make('image')
                    ->image()
                    ->required(),
                Select::make('type')
                    ->options([
            'coins' => 'Coins',
            'points' => 'Points',
            'video_reward' => 'Video reward',
            'discount' => 'Discount',
        ])
                    ->required(),
                TextInput::make('value')
                    ->numeric(),
                TextInput::make('price')
                    ->numeric()
                    ->prefix('$'),
                TextInput::make('max_claims')
                    ->required()
                    ->numeric()
                    ->default(1),
                DateTimePicker::make('start_at')
                    ->required(),
                DateTimePicker::make('end_at')
                    ->required(),
                Toggle::make('is_active')
                    ->required(),
            ]);
    }
}
