<?php

namespace App\Filament\Admin123\Resources\CoinTransactions\Pages;

use App\Filament\Admin123\Resources\CoinTransactions\CoinTransactionResource;
use Filament\Resources\Pages\CreateRecord;

class CreateCoinTransaction extends CreateRecord
{
    protected static string $resource = CoinTransactionResource::class;
}
