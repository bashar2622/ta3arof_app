<?php

namespace Tests\Feature;

use App\Models\User; // تأكد إنك استدعيت موديل المستخدم هون
use Illuminate\Foundation\Testing\RefreshDatabase;
use PHPUnit\Framework\Attributes\Test; // استدعاء الـ Attribute الجديد
use Tests\TestCase;

class UserApiTest extends TestCase
{
    use RefreshDatabase;

    #[Test]
    public function it_can_get_all_products_successfully()
    {
        // سطر كشف الأخطاء السحري
        $this->withoutExceptionHandling();

        // 1. الترتيب (Arrange)
        $user = User::factory()->create();
        $url = '/api/getAllUsers';

        // 2. التنفيذ (Act)
        $response = $this->actingAs($user)->getJson($url);

        // 3. التأكيد (Assert)
        $response->assertStatus(200);
    }
}
