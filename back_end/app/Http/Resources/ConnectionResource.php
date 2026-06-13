<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class ConnectionResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'status' => $this->status,
            'created_at' => $this->created_at,

            'reciever' => [
                'id' => $this->receiver_id,
            ],

            'sender' => $this->sender ? [
                'id' => $this->sender->id,
                'name' => $this->sender->profile->name ?? null,
                'avatar' => $this->sender->profile->avatar ?? null,
            ] : null,
        ];
    }
}
