<?php

namespace Tests\Feature;

use PHPUnit\Framework\Attributes\Test;
use Tests\TestCase;

class TryTest extends TestCase
{
    /**
     * A basic feature test example.
     */
    #[Test]
    public function it_can_get_all_users_profile_successfully(): void
    {
        $response = $this->getJson('api/getUserProfile');

        $response->assertOk();
    }
}
