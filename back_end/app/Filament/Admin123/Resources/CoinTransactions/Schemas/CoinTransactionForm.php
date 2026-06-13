<?php

namespace App\Filament\Admin123\Resources\CoinTransactions\Schemas;

use Filament\Forms\Components\TextInput;
use Filament\Schemas\Schema;

class CoinTransactionForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextInput::make('user_id')
                    ->required()
                    ->numeric(),
                TextInput::make('plan_id')
                    ->numeric(),
                TextInput::make('amount_paid')
                    ->required()
                    ->numeric(),
                TextInput::make('payment_method')
                    ->required(),
                TextInput::make('payment_id'),
                TextInput::make('status')
                    ->required()
                    ->default('pending'),
                TextInput::make('receipt_path'),
            ]);
    }
}
