<?php

namespace App\Filament\Resources\CoinTransactions\Tables;

use App\Jobs\AdminMessage;
use App\Models\CoinTransaction;
use Filament\Actions\Action;
use Filament\Actions\BulkActionGroup;
use Filament\Actions\DeleteBulkAction;
use Filament\Actions\EditAction;
use Filament\Forms\Components\Textarea;
use Filament\Notifications\Notification;
use Filament\Tables\Columns\ImageColumn;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;
use Illuminate\Support\Facades\DB;

class CoinTransactionsTable
{
    public static function configure(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('user.name') // عرض اسم المستخدم بدلاً من الـ ID
                    ->label('المستخدم')
                    ->sortable()
                    ->searchable(),

                TextColumn::make('plan.coins_amount')
                    ->label('العملات')
                    ->suffix(' عملة'),

                TextColumn::make('amount_paid')
                    ->label('المبلغ المدفوع')
                    ->money('USD')
                    ->sortable(),

                TextColumn::make('payment_method')
                    ->label('طريقة الدفع')
                    ->badge()
                    ->color('gray'),

                // عرض صورة الإيصال
                // داخل ملف CoinTransactionsTable.php

                ImageColumn::make('receipt_path')
                    ->label('الإيصال')
                    ->url(fn (CoinTransaction $record): string => route('admin.receipt.view', ['transaction' => $record->id]))
                    ->openUrlInNewTab() // اختياري: يفتح الصورة في نافذة جديدة عند الضغط عليها
                    ->square(),

                TextColumn::make('status')
                    ->label('الحالة')
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'pending' => 'warning',
                        'completed' => 'success',
                        'failed' => 'danger',
                    }),

                TextColumn::make('created_at')
                    ->label('تاريخ الطلب')
                    ->dateTime()
                    ->sortable(),
            ])
            ->filters([
                //
            ])
            ->recordActions([
                Action::make('approve')
                    ->label('قبول')
                    ->icon('heroicon-o-check-circle')
                    ->color('success')
                    ->requiresConfirmation()
                    ->visible(fn (CoinTransaction $record) => $record->status === 'pending')
                    ->action(function (CoinTransaction $record) {

                        $plan = $record->plan;

                        // 🎯 total coins (with bonus)
                        $totalCoins = $plan->coins_amount + ($record->bonus_offered ?? 0);

                        DB::transaction(function () use ($record, $totalCoins) {

                            // ✅ تحديث الحالة
                            $record->update([
                                'status' => 'completed',
                            ]);

                            // ✅ إضافة العملات
                            $record->user->wallet->increment('coins', $totalCoins);
                        });

                        // 🔥 رسالة ذكية (مع عرض البونص)
                        $message = "تم شحن {$plan->coins_amount} 🪙";

                        if ($record->bonus_offered > 0) {
                            $message .= " + {$record->bonus_offered} 🎁 بونص";
                        }

                        $message .= ' إلى محفظتك 💰';

                        AdminMessage::dispatch(
                            $message,
                            'تم قبول الطلب وشحن الرصيد',
                            $record->user->fcm_token,
                            'purchase_accepted',
                            'purchase_accepted'
                        );
                    }),

                // زر الرفض
                Action::make('reject')
                    ->label('رفض')
                    ->icon('heroicon-o-x-circle')
                    ->color('danger')
                    ->requiresConfirmation()
                    ->visible(fn (CoinTransaction $record) => $record->status === 'pending')
                    // إضافة حقل لإدخال سبب الرفض
                    ->form([
                        Textarea::make('rejection_reason')
                            ->label('سبب الرفض')
                            ->required(),
                    ])
                    ->action(function (CoinTransaction $record, array $data) {
                        $record->update([
                            'status' => 'failed',
                            'rejection_reason' => $data['rejection_reason'],
                        ]);
                        Notification::make()
                            ->title('تم رفض الإعلان وإرسال السبب')
                            ->danger()
                            ->send();
                        AdminMessage::dispatch(' يرجى مراجعة الادارة للتحقق من وصل الدفع ',
                            'تم رفض الطلب  ⚠️ ', $record->user->fcm_token, 'purchuse', 'purchuse');

                        // Notification::make()
                        //     ->title('تم رفض الطلب')
                        //     ->danger()
                        //     ->send();
                    }),
                EditAction::make(),
            ])
            ->toolbarActions([
                BulkActionGroup::make([
                    DeleteBulkAction::make(),
                ]),
            ]);
    }
}
