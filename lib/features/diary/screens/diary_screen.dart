import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/mood_model.dart';
import '../../../core/router/app_router.dart';
import '../../mood/providers/mood_provider.dart';

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key});
  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  DateTime _focusedMonth = DateTime.now();
  DateTime? _selectedDay;

  List<DateTime> _daysInMonth(DateTime month) {
    final last = DateTime(month.year, month.month + 1, 0);
    return List.generate(
        last.day, (i) => DateTime(month.year, month.month, i + 1));
  }

  String _monthLabel(DateTime d) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[d.month - 1]} ${d.year}';
  }

  Color _moodColor(int? mood) {
    switch (mood) {
      case 0:
        return AppColors.moodGreat;
      case 1:
        return AppColors.moodGood;
      case 2:
        return AppColors.moodOkay;
      case 3:
        return AppColors.moodPoor;
      case 4:
        return AppColors.moodBad;
      default:
        return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodProvider>(
      builder: (_, provider, __) {
        final days = _daysInMonth(_focusedMonth);
        final paddingDays = days.first.weekday - 1; // Mon=1 → 0 padding

        final selectedEntries = _selectedDay == null
            ? <MoodEntry>[]
            : provider.entries
                .where((e) =>
                    e.date.year == _selectedDay!.year &&
                    e.date.month == _selectedDay!.month &&
                    e.date.day == _selectedDay!.day)
                .toList();

        final monthEntries = provider.entries
            .where((e) =>
                e.date.year == _focusedMonth.year &&
                e.date.month == _focusedMonth.month)
            .toList()
          ..sort((a, b) => b.date.compareTo(a.date));

        final displayEntries =
            _selectedDay != null ? selectedEntries : monthEntries;

        return Scaffold(
          backgroundColor: const Color(0xFFF7F3FF),
          body: SafeArea(
            child: Column(
              children: [
                // ── Header + calendar (non-scrolling) ──
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    children: [
                      // Title row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('My Diary',
                              style: AppTextStyles.h3
                                  .copyWith(color: AppColors.textDark)),
                          GestureDetector(
                            onTap: () =>
                                context.push('${AppRoutes.main}/mood-checkin'),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.add,
                                      color: Colors.white, size: 16),
                                  const SizedBox(width: 4),
                                  Text('Add',
                                      style: AppTextStyles.caption.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Month navigation
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.chevron_left,
                                color: AppColors.primary),
                            onPressed: () => setState(() {
                              _focusedMonth = DateTime(
                                  _focusedMonth.year, _focusedMonth.month - 1);
                              _selectedDay = null;
                            }),
                          ),
                          Text(_monthLabel(_focusedMonth),
                              style: AppTextStyles.body1.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textDark)),
                          IconButton(
                            icon: const Icon(Icons.chevron_right,
                                color: AppColors.primary),
                            onPressed: () => setState(() {
                              _focusedMonth = DateTime(
                                  _focusedMonth.year, _focusedMonth.month + 1);
                              _selectedDay = null;
                            }),
                          ),
                        ],
                      ),

                      // Day-of-week headers
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            'Mon',
                            'Tue',
                            'Wed',
                            'Thu',
                            'Fri',
                            'Sat',
                            'Sun'
                          ]
                              .map((d) => Expanded(
                                    child: Center(
                                      child: Text(d,
                                          style: AppTextStyles.caption.copyWith(
                                              color: AppColors.textGrey,
                                              fontWeight: FontWeight.w600)),
                                    ),
                                  ))
                              .toList(),
                        ),
                      ),

                      // Calendar grid — sized exactly to its rows to avoid overflow
                      LayoutBuilder(
                        builder: (ctx, constraints) {
                          final cellSize = constraints.maxWidth / 7;
                          final totalCells = paddingDays + days.length;
                          final rows = (totalCells / 7).ceil();
                          return SizedBox(
                            height: cellSize * rows,
                            child: GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 7,
                                childAspectRatio: 1,
                              ),
                              itemCount: totalCells,
                              itemBuilder: (_, index) {
                                if (index < paddingDays) {
                                  return const SizedBox();
                                }
                                final day = days[index - paddingDays];
                                final entry = provider.entryForDate(day);
                                final now = DateTime.now();
                                final isToday = day.year == now.year &&
                                    day.month == now.month &&
                                    day.day == now.day;
                                final isSelected = _selectedDay != null &&
                                    day.year == _selectedDay!.year &&
                                    day.month == _selectedDay!.month &&
                                    day.day == _selectedDay!.day;

                                return GestureDetector(
                                  onTap: () => setState(() {
                                    _selectedDay = isSelected ? null : day;
                                  }),
                                  child: Container(
                                    margin: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.primary
                                          : isToday
                                              ? AppColors.primaryLight
                                              : Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          '${day.day}',
                                          style: AppTextStyles.caption.copyWith(
                                            color: isSelected
                                                ? Colors.white
                                                : isToday
                                                    ? AppColors.primary
                                                    : AppColors.textDark,
                                            fontWeight: isToday || isSelected
                                                ? FontWeight.w700
                                                : FontWeight.w400,
                                          ),
                                        ),
                                        if (entry != null)
                                          Container(
                                            width: 5,
                                            height: 5,
                                            margin:
                                                const EdgeInsets.only(top: 2),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? Colors.white
                                                  : _moodColor(
                                                      entry.generalMood),
                                              shape: BoxShape.circle,
                                            ),
                                          )
                                        else
                                          const SizedBox(height: 7),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),

                // ── Activity filter chips ──
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _ActivityChip(label: 'All', selected: true),
                        _ActivityChip(label: 'Exercise'),
                        _ActivityChip(label: 'Sleep'),
                        _ActivityChip(label: 'Meditation'),
                        _ActivityChip(label: 'Social'),
                        _ActivityChip(label: 'Work'),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // ── Entries list ──
                Expanded(
                  child: displayEntries.isEmpty
                      ? _EmptyState(
                          onTap: () =>
                              context.push('${AppRoutes.main}/mood-checkin'),
                          selectedDay: _selectedDay,
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                          itemCount: displayEntries.length,
                          itemBuilder: (_, i) =>
                              _DiaryCard(entry: displayEntries[i]),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Chip ─────────────────────────────────────────────────────────────────────
class _ActivityChip extends StatelessWidget {
  final String label;
  final bool selected;
  const _ActivityChip({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : const Color(0xFFF0EBF8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: AppTextStyles.caption.copyWith(
          color: selected ? Colors.white : AppColors.textGrey,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }
}

// ── Empty state ───────────────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  final VoidCallback onTap;
  final DateTime? selectedDay;
  const _EmptyState({required this.onTap, this.selectedDay});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.book_outlined,
                  size: 40, color: AppColors.primary),
            ),
            const SizedBox(height: 16),
            Text(
              selectedDay != null ? 'No entry for this day' : 'No entries yet',
              style: AppTextStyles.h3.copyWith(color: AppColors.textDark),
            ),
            const SizedBox(height: 8),
            Text(
              'Log your mood and activities\nto see them here',
              textAlign: TextAlign.center,
              style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
            ),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: onTap,
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  'Start Check-in',
                  style: AppTextStyles.button.copyWith(height: 1.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Diary card ────────────────────────────────────────────────────────────────
class _DiaryCard extends StatelessWidget {
  final MoodEntry entry;
  const _DiaryCard({required this.entry});

  Color get _moodColor {
    switch (entry.generalMood) {
      case 0:
        return AppColors.moodGreat;
      case 1:
        return AppColors.moodGood;
      case 2:
        return AppColors.moodOkay;
      case 3:
        return AppColors.moodPoor;
      default:
        return AppColors.moodBad;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            decoration: BoxDecoration(
              color: _moodColor.withOpacity(0.08),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            child: Row(
              children: [
                Text(entry.moodEmoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.moodLabel,
                          style: AppTextStyles.body1.copyWith(
                              fontWeight: FontWeight.w700, color: _moodColor)),
                      Text(
                        '${_dayName(entry.date.weekday)}, ${entry.date.day} ${_monthShort(entry.date.month)}',
                        style: AppTextStyles.caption
                            .copyWith(color: AppColors.textGrey),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: _moodColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${entry.overallScore}/100',
                    style: AppTextStyles.caption.copyWith(
                        color: _moodColor, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          if (entry.selectedTags.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: entry.selectedTags
                    .map((tag) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0EBF8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(tag,
                              style: AppTextStyles.caption
                                  .copyWith(color: AppColors.primary)),
                        ))
                    .toList(),
              ),
            ),
          if (entry.comment.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Text(
                entry.comment,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body2
                    .copyWith(color: AppColors.textGrey, height: 1.5),
              ),
            ),
          const SizedBox(height: 14),
        ],
      ),
    );
  }

  String _dayName(int weekday) {
    const d = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    return d[(weekday - 1) % 7];
  }

  String _monthShort(int month) {
    const m = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return m[month - 1];
  }
}
