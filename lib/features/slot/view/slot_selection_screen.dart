import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../station/model/station_model.dart';
import '../controller/slot_controller.dart';
import '../model/slot_model.dart';
import '../state/slot_state.dart';
import '../widget/slot_station_info.dart';
import '../widget/slot_date_header.dart';
import '../widget/slots_section.dart';
import '../widget/slot_selection_bottom_bar.dart';
import '../../common/theme/app_spacing.dart';

class SlotSelectionScreen extends ConsumerStatefulWidget {
  final StationModel station;

  const SlotSelectionScreen({super.key, required this.station});

  @override
  ConsumerState<SlotSelectionScreen> createState() =>
      _SlotSelectionScreenState();
}

class _SlotSelectionScreenState extends ConsumerState<SlotSelectionScreen> {
  SlotModel? _selectedSlot;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadSlotsForDate();
    });
  }

  void _loadSlotsForDate() {
    final dateString = DateFormat('yyyy-MM-dd').format(_selectedDate);
    ref
        .read(slotControllerProvider.notifier)
        .loadSlots(widget.station.id, date: dateString);
  }

  void _handleDateChanged(DateTime newDate) {
    setState(() {
      _selectedDate = newDate;
      _selectedSlot = null; // Clear selection when date changes
    });
    _loadSlotsForDate();
  }

  void _handleSlotSelection(SlotModel slot) {
    // Don't allow selecting booked slots
    if (!slot.isBooked) {
      setState(() => _selectedSlot = slot);
    }
  }

  List<SlotModel> _filterSlotsByTime(List<SlotModel> slots) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selectedDay = DateTime(_selectedDate.year, _selectedDate.month, _selectedDate.day);

    // If selected date is today, filter out past times
    if (selectedDay.isAtSameMomentAs(today)) {
      return slots.where((slot) {
        // Parse the time from the slot
        final timeParts = slot.startTime.replaceAll(RegExp(r'[APM\s]'), '').split(':');
        if (timeParts.length != 2) return true;

        int hour = int.tryParse(timeParts[0]) ?? 0;
        final minute = int.tryParse(timeParts[1]) ?? 0;

        // Convert to 24-hour format
        if (slot.startTime.contains('PM') && hour != 12) {
          hour += 12;
        } else if (slot.startTime.contains('AM') && hour == 12) {
          hour = 0;
        }

        final slotTime = DateTime(now.year, now.month, now.day, hour, minute);
        return slotTime.isAfter(now);
      }).toList();
    }

    // For future dates, show all slots
    return slots;
  }

  void _handleContinue() {
    if (_selectedSlot != null) {
      final dateString = DateFormat('yyyy-MM-dd').format(_selectedDate);
      Navigator.pushNamed(
        context,
        '/order-summary',
        arguments: {
          'station': widget.station,
          'slot': _selectedSlot,
          'date': dateString,
        },
      ).then((_) {
        // Refresh slots when coming back (in case slot was unavailable)
        // Only reload if the widget is still mounted
        if (mounted) {
          _loadSlotsForDate();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final slotState = ref.watch(slotControllerProvider);

    ref.listen<SlotState>(slotControllerProvider, (_, next) {
      if (next.isFailure && next.errorMessage != null) {
        Fluttertoast.showToast(
          msg: next.errorMessage!,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    });

    final filteredSlots = _filterSlotsByTime(slotState.slots);
    final hasAvailableSlots = filteredSlots.any((slot) => !slot.isBooked);

    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          AppStrings.selectTimeSlot,
          style: TextStyle(
              color: AppColors.secondary, fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.secondary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: slotState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : slotState.isFailure
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline,
                                size: 48, color: AppColors.error),
                            const SizedBox(height: AppSpacing.md),
                            Text(slotState.errorMessage ?? 'Failed to load slots'),
                            const SizedBox(height: AppSpacing.md),
                            TextButton.icon(
                              onPressed: _loadSlotsForDate,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : SingleChildScrollView(
                        padding:
                            const EdgeInsets.all(AppSpacing.screenPadding),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SlotStationInfo(station: widget.station),
                            const SizedBox(height: AppSpacing.lg),
                            SlotDateHeader(
                              selectedDate: _selectedDate,
                              onDateChanged: _handleDateChanged,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            if (filteredSlots.isEmpty || !hasAvailableSlots)
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(AppSpacing.xl),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.event_busy,
                                        size: 64,
                                        color: AppColors.textTertiary,
                                      ),
                                      const SizedBox(height: AppSpacing.md),
                                      Text(
                                        'No available slots for this date',
                                        style: TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 16,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            else
                              SlotsSection(
                                slots: filteredSlots,
                                selectedSlot: _selectedSlot,
                                onSlotSelected: _handleSlotSelection,
                              ),
                          ],
                        ),
                      ),
          ),
          SlotSelectionBottomBar(
            selectedSlot: _selectedSlot,
            selectedPump: 1,
            onContinue: _selectedSlot != null ? _handleContinue : null,
          ),
        ],
      ),
    );
  }
}
