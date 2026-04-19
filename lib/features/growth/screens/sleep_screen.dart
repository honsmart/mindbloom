import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../providers/growth_provider.dart';
import '../../../shared/widgets/mindbloom_button.dart';

class SleepScreen extends StatefulWidget {
  const SleepScreen({super.key});

  @override
  State<SleepScreen> createState() => _SleepScreenState();
}

class _SleepScreenState extends State<SleepScreen> {
  double _hours = 7;
  int _quality = 2; // 0=Poor 1=Fair 2=Good 3=Great
  bool _saving = false;

  static const _qualityLabels = ['Poor', 'Fair', 'Good', 'Great'];
  static const _qualityColors = [
    AppColors.error,
    AppColors.warning,
    AppColors.success,
    Color(0xFF27AE60),
  ];

  Future<void> _save() async {
    setState(() => _saving = true);
    await context.read<GrowthProvider>().logSleep(_hours, _quality);
    if (mounted) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sleep logged!'),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primary),
        title: Text('Sleep Tracker', style: AppTextStyles.h3),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hours slider
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.navy,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    'Hours slept',
                    style: AppTextStyles.body1.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_hours.toStringAsFixed(1)}h',
                    style: AppTextStyles.h1.copyWith(
                        color: Colors.white,
                        fontStyle: FontStyle.normal,
                        fontSize: 52),
                  ),
                  Slider(
                    value: _hours,
                    min: 0,
                    max: 12,
                    divisions: 24,
                    onChanged: (v) => setState(() => _hours = v),
                    activeColor: AppColors.primary,
                    inactiveColor: Colors.white.withOpacity(0.3),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('0h',
                          style: AppTextStyles.caption
                              .copyWith(color: Colors.white70)),
                      Text('12h',
                          style: AppTextStyles.caption
                              .copyWith(color: Colors.white70)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Text('Sleep quality', style: AppTextStyles.h3),
            const SizedBox(height: 16),

            Row(
              children: List.generate(4, (i) {
                final selected = _quality == i;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _quality = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: selected
                            ? _qualityColors[i]
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? _qualityColors[i]
                              : AppColors.inputBorder,
                        ),
                      ),
                      child: Text(
                        _qualityLabels[i],
                        textAlign: TextAlign.center,
                        style: AppTextStyles.body2.copyWith(
                          color: selected ? Colors.white : AppColors.textGrey,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 32),

            // Recent logs
            Text('Recent', style: AppTextStyles.h3),
            const SizedBox(height: 12),
            Consumer<GrowthProvider>(
              builder: (_, g, __) {
                final recent = g.recentSleep(days: 5);
                if (recent.isEmpty) {
                  return Center(
                    child: Text('No logs yet',
                        style: AppTextStyles.body2
                            .copyWith(color: AppColors.textGrey)),
                  );
                }
                return Column(
                  children: recent.map((e) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppColors.navy.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.bedtime_outlined,
                            color: AppColors.navy, size: 22),
                      ),
                      title: Text('${e.hours.toStringAsFixed(1)}h sleep',
                          style: AppTextStyles.body1),
                      subtitle: Text(
                        _qualityLabels[e.quality],
                        style: AppTextStyles.body2.copyWith(
                            color: _qualityColors[e.quality]),
                      ),
                      trailing: Text(
                        '${e.date.day}/${e.date.month}',
                        style: AppTextStyles.caption,
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 32),

            MindbloomButton(
              label: 'Log Sleep',
              isLoading: _saving,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
