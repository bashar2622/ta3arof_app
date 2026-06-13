<?php

namespace App\Services;

use App\Repositories\InterestRepository;

class InterestService
{
    protected InterestRepository $interestRepository;

    public function __construct(InterestRepository $interestRepository)
    {
        $this->interestRepository = $interestRepository;
    }

    public function getInterests()
    {
        return ['interests' => $this->interestRepository->getAll()];
    }

    public function getInterest(int $id)
    {
        return $this->interestRepository->findById($id);
    }

    public function createInterest(array $data)
    {
        return $this->interestRepository->create($data);
    }

    public function updateInterest(int $id, array $data)
    {
        return $this->interestRepository->update($id, $data);
    }

    public function deleteInterest(int $id): bool
    {
        return $this->interestRepository->delete($id);
    }
}
