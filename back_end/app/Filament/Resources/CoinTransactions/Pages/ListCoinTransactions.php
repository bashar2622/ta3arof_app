<?php

namespace App\Filament\Resources\CoinTransactions\Pages;

use App\Filament\Resources\CoinTransactions\CoinTransactionResource;
use Filament\Actions\CreateAction;
use Filament\Resources\Pages\ListRecords;

class ListCoinTransactions extends ListRecords
{
    protected static string $resource = CoinTransactionResource::class;

    protected function getHeaderActions(): array
    {
        return [
            CreateAction::make(),
        ];
    }
}
