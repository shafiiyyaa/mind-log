import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../core/constants/mood_data.dart';
import '../../core/models/daily_entry.dart';
import '../../core/services/mood_service.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/widgets/common_widgets.dart';
import 'widgets/entry_detail_sheet.dart';

enum HistoryViewMode { list, calendar }

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final _moodService = MoodService();
  List<DailyEntry> _entries = [];
  bool _loading = true;
  HistoryViewMode _mode = HistoryViewMode.list;
  DateTime _focusedDay = DateTime.now();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final entries = await _moodService.getAllEntries();
      if (mounted) setState(() => _entries = entries);
    } catch (_) {
      // biarkan list kosong kalau gagal
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Map<DateTime, DailyEntry> get _entriesByDate =>
      {for (final e in _entries) DateTime(e.date.year, e.date.month, e.date.day): e};

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;

    return MindLogScaffold(
      body: RefreshIndicator(
        onRefresh: _load,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Riwayat 📖', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: theme.textPrimary)),
                      Text('Perjalanan emosimu', style: TextStyle(color: theme.textSecondary, fontSize: 13)),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.all(4),
                    child: Row(
                      children: [
                        _ToggleIcon(
                          icon: Icons.list,
                          active: _mode == HistoryViewMode.list,
                          onTap: () => setState(() => _mode = HistoryViewMode.list),
                        ),
                        _ToggleIcon(
                          icon: Icons.calendar_month,
                          active: _mode == HistoryViewMode.calendar,
                          onTap: () => setState(() => _mode = HistoryViewMode.calendar),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (_loading)
                Padding(padding: const EdgeInsets.only(top: 40), child: Center(child: CircularProgressIndicator(color: theme.primary)))
              else if (_entries.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: Center(child: Text('Belum ada catatan. Yuk mulai isi Home hari ini 🌱', style: TextStyle(color: theme.textSecondary))),
                )
              else if (_mode == HistoryViewMode.list)
                _buildList(theme)
              else
                _buildCalendar(theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildList(theme) {
    return Column(
      children: _entries.map((e) {
        final mood = moodById(e.mood);
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: MindLogCard(
            onTap: () => showEntryDetailSheet(context, e),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(color: mood.circleColor, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: Text(mood.emoji, style: const TextStyle(fontSize: 22)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(mood.label, style: TextStyle(fontWeight: FontWeight.w700, color: theme.textPrimary)),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: stressBadgeColor(e.stressLevel).withOpacity(0.18),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text('Stres ${e.stressLevel}',
                                style: TextStyle(color: stressBadgeColor(e.stressLevel), fontSize: 11, fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text('${_dayName(e.date)}, ${e.date.day} ${_monthShort(e.date)}', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
                      if (e.journalText.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            e.journalText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: theme.textSecondary, fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: theme.textSecondary),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCalendar(theme) {
    final byDate = _entriesByDate;
    return MindLogCard(
      padding: const EdgeInsets.all(8),
      child: TableCalendar(
        firstDay: DateTime.now().subtract(const Duration(days: 365)),
        lastDay: DateTime.now(),
        focusedDay: _focusedDay,
        calendarFormat: CalendarFormat.month,
        selectedDayPredicate: (_) => false,
        onDaySelected: (selected, focused) {
          setState(() => _focusedDay = focused);
          final entry = byDate[DateTime(selected.year, selected.month, selected.day)];
          if (entry != null) {
            showEntryDetailSheet(context, entry);
          } else {
            showMindLogSnackBar(context, 'Tidak ada catatan pada tanggal ini');
          }
        },
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(color: theme.primary.withOpacity(0.4), shape: BoxShape.circle),
          selectedDecoration: BoxDecoration(color: theme.primary, shape: BoxShape.circle),
        ),
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          titleTextStyle: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        calendarBuilders: CalendarBuilders(
          markerBuilder: (context, day, _) {
            final entry = byDate[DateTime(day.year, day.month, day.day)];
            if (entry == null) return null;
            final mood = moodById(entry.mood);
            return Positioned(bottom: 4, child: Text(mood.emoji, style: const TextStyle(fontSize: 12)));
          },
        ),
      ),
    );
  }

  String _dayName(DateTime d) => const ['Senin', 'Selasa', 'Rabu', 'Kamis', "Jum'at", 'Sabtu', 'Minggu'][d.weekday - 1];
  String _monthShort(DateTime d) =>
      const ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'][d.month - 1];
}

class _ToggleIcon extends StatelessWidget {
  final IconData icon;
  final bool active;
  final VoidCallback onTap;
  const _ToggleIcon({required this.icon, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: active ? theme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 18, color: active ? Colors.white : theme.textSecondary),
      ),
    );
  }
}