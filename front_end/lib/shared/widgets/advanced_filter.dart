import 'package:flutter/material.dart';

class FiltersBottomSheetContent extends StatefulWidget {
  const FiltersBottomSheetContent({super.key});

  @override
  State<FiltersBottomSheetContent> createState() =>
      _FiltersBottomSheetContentState();
}

class _FiltersBottomSheetContentState extends State<FiltersBottomSheetContent> {
  RangeValues ageRange = const RangeValues(18, 35);
  bool showOnlineOnly = false;
  bool premiumFilterEnabled = false; // لاحقًا يُفعّل بالاشتراك

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // العنوان
            Text(
              "تصفية النتائج",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),

            Text(
              "خصص نتائج البحث لتحصل على تطابقات أدق ✨",
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 18),

            // القسم الأساسي
            _SectionTitle("الفلاتر الأساسية"),

            _CardSection(
              children: [
                // العمر
                _FilterRow(
                  icon: Icons.cake_outlined,
                  title: "الفئة العمرية",
                  trailing: Text(
                    "${ageRange.start.toInt()} - ${ageRange.end.toInt()}",
                  ),
                ),
                RangeSlider(
                  values: ageRange,
                  min: 18,
                  max: 60,
                  divisions: 42,
                  labels: RangeLabels(
                    "${ageRange.start.toInt()}",
                    "${ageRange.end.toInt()}",
                  ),
                  onChanged: (v) => setState(() => ageRange = v),
                ),

                const SizedBox(height: 12),

                // اونلاين فقط
                SwitchListTile(
                  value: showOnlineOnly,
                  onChanged: (v) => setState(() => showOnlineOnly = v),
                  title: const Text("إظهار المستخدمين المتصلين فقط"),
                  secondary: const Icon(Icons.circle_outlined),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // PREMIUM SECTION 🔒
            _SectionTitle("فلاتر متقدمة (Premium)"),
            _CardSection(
              premium: true,
              children: [
                _PremiumFilter(
                  icon: Icons.location_on_outlined,
                  title: "بحث حسب المسافة",
                  subtitle: "تحديد نطاق الموقع الجغرافي",
                  enabled: premiumFilterEnabled,
                ),

                _PremiumFilter(
                  icon: Icons.favorite_outline,
                  title: "إظهار من أعجب بي",
                  subtitle: "ميزة حصرية للمشتركين",
                  enabled: premiumFilterEnabled,
                ),

                _PremiumFilter(
                  icon: Icons.verified_outlined,
                  title: "إظهار الحسابات الموثّقة فقط",
                  subtitle: "زيادة فرص التطابق الحقيقي",
                  enabled: premiumFilterEnabled,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // الأزرار
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("إلغاء"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () {},
                    child: const Text("تطبيق الفلاتر"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.titleMedium);
  }
}

class _CardSection extends StatelessWidget {
  final List<Widget> children;
  final bool premium;

  const _CardSection({required this.children, this.premium = false});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: premium
            ? color.secondaryContainer.withValues(alpha: 0.35)
            : color.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(children: children),
    );
  }
}

class _FilterRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;

  const _FilterRow({required this.icon, required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 12),
        Expanded(child: Text(title)),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _PremiumFilter extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool enabled;

  const _PremiumFilter({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(
        enabled ? Icons.lock_open_rounded : Icons.lock_rounded,
        color: enabled ? color.primary : color.outline,
      ),
      enabled: enabled,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      onTap: enabled ? () {} : null,
    );
  }
}
