<?php

namespace App\Filament\Resources\CoinTransactions\Pages;

use App\Filament\Resources\CoinTransactions\CoinTransactionResource;
use Filament\Resources\Pages\CreateRecord;

class CreateCoinTransaction extends CreateRecord
{
    protected static string $resource = CoinTransactionResource::class;
}
