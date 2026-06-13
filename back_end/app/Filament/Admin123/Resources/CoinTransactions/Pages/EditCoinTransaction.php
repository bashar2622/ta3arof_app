<?php

namespace App\Filament\Admin123\Resources\CoinTransactions\Pages;

use App\Filament\Admin123\Resources\CoinTransactions\CoinTransactionResource;
use Filament\Actions\DeleteAction;
use Filament\Resources\Pages\EditRecord;

class EditCoinTransaction extends EditRecord
{
    protected static string $resource = CoinTransactionResource::class;

    protected function getHeaderActions(): array
    {
        return [
            DeleteAction::make(),
        ];
    }
}
