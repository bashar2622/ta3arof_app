<?php

namespace App\Repositories;

use App\Models\Interest;

class InterestRepository
{
    public function getAll()
    {
        return Interest::select('id', 'name', 'badge_id')  // تحديد الأعمدة المطلوبة من جدول interests
            ->with(['badge' => function ($query) {
                $query->select('id', 'name');  // تحديد الأعمدة المطلوبة من جدول badges
            }])
            ->get();
    }

    public function findById(int $id): ?Interest
    {
        return Interest::find($id);
    }

    public function create(array $data): Interest
    {
        return Interest::create($data);
    }

    public function update(int $id, array $data): ?Interest
    {
        $interest = Interest::find($id);
        if (!$interest) {
            return null;
        }

        $interest->update($data);
        return $interest;
    }

    public function delete(int $id): bool
    {
        $interest = Interest::find($id);
        if (!$interest) {
            return false;
        }

        return (bool) $interest->delete();
    }
}
