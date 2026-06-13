<?php

namespace App\Filament\Admin123\Resources\CoinTransactions\Pages;

use App\Filament\Admin123\Resources\CoinTransactions\CoinTransactionResource;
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
