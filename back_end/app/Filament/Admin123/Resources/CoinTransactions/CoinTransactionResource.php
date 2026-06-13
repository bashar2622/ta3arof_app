<?php

namespace App\Filament\Admin123\Resources\CoinTransactions;

use App\Filament\Admin123\Resources\CoinTransactions\Pages\CreateCoinTransaction;
use App\Filament\Admin123\Resources\CoinTransactions\Pages\EditCoinTransaction;
use App\Filament\Admin123\Resources\CoinTransactions\Pages\ListCoinTransactions;
use App\Filament\Admin123\Resources\CoinTransactions\Schemas\CoinTransactionForm;
use App\Filament\Admin123\Resources\CoinTransactions\Tables\CoinTransactionsTable;
use App\Models\CoinTransaction;
use BackedEnum;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Table;

class CoinTransactionResource extends Resource
{
    protected static ?string $model = CoinTransaction::class;

    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedRectangleStack;

    protected static ?string $recordTitleAttribute = 'id';

    public static function form(Schema $schema): Schema
    {
        return CoinTransactionForm::configure($schema);
    }

    public static function table(Table $table): Table
    {
        return CoinTransactionsTable::configure($table);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => ListCoinTransactions::route('/'),
            'create' => CreateCoinTransaction::route('/create'),
            'edit' => EditCoinTransaction::route('/{record}/edit'),
        ];
    }
}
