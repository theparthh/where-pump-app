import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../station/model/station_model.dart';
import '../model/slot_model.dart';
import '../repo/slot_repository.dart';
import '../widget/pump_selector.dart';
import '../widget/slot_station_info.dart';
import '../widget/slot_date_header.dart';
import '../widget/slots_section.dart';
import '../widget/slot_selection_bottom_bar.dart';
import '../../common/theme/app_spacing.dart';

class SlotSelectionScreen extends StatefulWidget {
  final StationModel station;

  const SlotSelectionScreen({super.key, required this.station});

  @override
  State<SlotSelectionScreen> createState() => _SlotSelectionScreenState();
}

class _SlotSelectionScreenState extends State<SlotSelectionScreen> {
  int _selectedPump = 1;
  SlotModel? _selectedSlot;
  late Map<int, List<SlotModel>> _allPumpSlots;
  final int _pumpCount = 3;

  @override
  void initState() {
    super.initState();
    _loadSlots();
  }

  void _loadSlots() {
    _allPumpSlots = SlotRepository.getSlotsForAllPumps(_pumpCount);
  }

  List<SlotModel> get _currentSlots {
    return _allPumpSlots[_selectedPump] ?? [];
  }

  void _handlePumpSelection(int pumpNumber) {
    setState(() {
      _selectedPump = pumpNumber;
      _selectedSlot = null;
    });
  }

  void _handleSlotSelection(SlotModel slot) {
    setState(() {
      _selectedSlot = slot;
    });
  }

  void _handleContinue() {
    if (_selectedSlot != null) {
      Navigator.pushNamed(
        context,
        '/order-summary',
        arguments: {'station': widget.station, 'slot': _selectedSlot},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          AppStrings.selectTimeSlot,
          style: TextStyle(
            color: AppColors.secondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.secondary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SlotStationInfo(station: widget.station),
                  const SizedBox(height: AppSpacing.lg),
                  const SlotDateHeader(),
                  const SizedBox(height: AppSpacing.lg),
                  PumpSelector(
                    pumpCount: _pumpCount,
                    selectedPump: _selectedPump,
                    onPumpSelected: _handlePumpSelection,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  SlotsSection(
                    slots: _currentSlots,
                    selectedSlot: _selectedSlot,
                    onSlotSelected: _handleSlotSelection,
                  ),
                ],
              ),
            ),
          ),
          SlotSelectionBottomBar(
            selectedSlot: _selectedSlot,
            selectedPump: _selectedPump,
            onContinue: _selectedSlot != null ? _handleContinue : null,
          ),
        ],
      ),
    );
  }
}
