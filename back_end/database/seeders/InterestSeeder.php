<?php

namespace Database\Seeders;

use App\Models\Interest;
use App\Models\Badge;
use Illuminate\Database\Seeder;

class InterestSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // المصفوفة التي تحتوي على أسماء الاهتمامات
        $interests = [
            'الطبخ',
            'السفر',
            'الدراسة',
            'الكتابة',
            'الموسيقى',
            'الصيد',
            'التصميم',
            'كرة القدم',
            'السينما',
            'التصوير',
            'لعب الورق',
            'كرة السلة',
            'الزواج',
            'الصداقة',
            'التعارف العاطفي',
            'رياضي',
            'أسافر كثيرا',
            'أحب الحيوانات الأليفة',
            'خريج جامعة',
            'طالب مدرسي',
            'صاحب بزنس',
            'مهندس',
            'طبيب',
            'موظف',
            'رائد أعمال',
            'مؤثر سوشال ميديا'


        ];

        // تخصيص badge_id يدويًا لكل اهتمام
        $badgeAssignments = [
            'الطبخ' => 'interests_badges',
            'السفر' => 'interests_badges',
            'الشطرنج' => 'interests_badges',
            'الدراسة' => 'interests_badges',
            'البرمجة' => 'interests_badges',
            'الكتابة' => 'interests_badges',
            'العمل' => 'interests_badges',
            'الألعاب' => 'interests_badges',
            'الموسيقى' => 'interests_badges',
            'الصيد' => 'interests_badges',
            'الرسم' => 'interests_badges',  // يمكنك تخصيصها كما تريد
            'التصميم' => 'interests_badges',
            'كرة القدم' => 'interests_badges',
            'الألعاب الالكترونية' => 'interests_badges',
            'السينما' => 'interests_badges',
            'التصوير' => 'interests_badges',
            'المغامرات' => 'interests_badges',
            'لعب الورق' => 'interests_badges',
            'كرة السلة' => 'interests_badges',
            'الزواج' => 'relationship_badges',
            'الصداقة' => 'relationship_badges',
            'التعارف العاطفي' => 'relationship_badges',
            'رياضي' => 'lifestyle_badges',
            'أسافر كثيرا' => 'lifestyle_badges',
            'أحب الحيوانات الأليفة' => 'lifestyle_badges',
            'خريج جامعة' => 'education_career_badges',
            'طالب مدرسي' => 'education_career_badges',
            'صاحب بزنس' => 'education_career_badges',
            'مهندس' => 'education_career_badges',
            'طبيب' => 'education_career_badges',
            'موظف' => 'education_career_badges',
            'رائد أعمال' => 'education_career_badges',
            'مؤثر سوشال ميديا' => 'education_career_badges',



        ];



        // التكرار على الـ interests وإضافة badge_id يدويًا
        foreach ($interests as $interestName) {
            // احصل على الـ badge_id بناءً على الـ badge الذي تم تخصيصه
            $badge = Badge::where('name', $badgeAssignments[$interestName])->first();

            // إذا كانت الشارة موجودة، أضف الـ interest
            if ($badge) {
                Interest::create([
                    'name' => $interestName,
                    'badge_id' => $badge->id, // ربط الـ interest بالـ badge_id المخصص
                ]);
            }
        }
    }
}
