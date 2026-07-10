import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/services/healthcare_activity_service.dart';
import 'package:healthcare/ui/screens/top_doctors/top_doctors_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class DoctorDetailScreen extends StatefulWidget {
  const DoctorDetailScreen({super.key, required this.doctor});

  final DoctorData doctor;

  @override
  State<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<DoctorDetailScreen> {
  int _selectedDay = 2;
  int _selectedTime = 5;
  bool _booked = false;

  static const List<_AppointmentDay> _days = [
    _AppointmentDay(day: 'Mon', date: '21'),
    _AppointmentDay(day: 'Tue', date: '22'),
    _AppointmentDay(day: 'Wed', date: '23', selected: true),
    _AppointmentDay(day: 'Thu', date: '24'),
    _AppointmentDay(day: 'Fri', date: '25'),
    _AppointmentDay(day: 'Sat', date: '26'),
  ];

  static const List<_AppointmentTime> _times = [
    _AppointmentTime('09:00 AM', disabled: true),
    _AppointmentTime('10:00 AM'),
    _AppointmentTime('11:00 AM', disabled: true),
    _AppointmentTime('01:00 PM', disabled: true),
    _AppointmentTime('02:00 PM'),
    _AppointmentTime('03:00 PM'),
    _AppointmentTime('04:00 PM'),
    _AppointmentTime('07:00 PM'),
    _AppointmentTime('08:00 PM', disabled: true),
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 42),
              const _DoctorDetailHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(30, 54, 30, 26),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _DoctorSummary(doctor: widget.doctor),
                      const SizedBox(height: 55),
                      const Text('About', style: AppTextStyles.detailSection),
                      const SizedBox(height: 21),
                      const _AboutText(),
                      const SizedBox(height: 47),
                      _DaySelector(
                        days: _days,
                        selectedDay: _selectedDay,
                        onSelected: (index) =>
                            setState(() => _selectedDay = index),
                      ),
                      const SizedBox(height: 48),
                      const Divider(color: Color(0xFFE0E8F7), height: 1),
                      const SizedBox(height: 43),
                      _TimeGrid(
                        times: _times,
                        selectedTime: _selectedTime,
                        onSelected: (index) =>
                            setState(() => _selectedTime = index),
                      ),
                      const SizedBox(height: 70),
                      _BookAppointmentButton(
                        booked: _booked,
                        onPressed: () async {
                          setState(() => _booked = true);
                          await HealthcareActivityService.addAppointment(
                            '${widget.doctor.name} • ${_days[_selectedDay].day} ${_times[_selectedTime].label}',
                          );
                          if (!context.mounted) {
                            return;
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Appointment booked with ${widget.doctor.name} on ${_days[_selectedDay].day} at ${_times[_selectedTime].label}',
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DoctorDetailHeader extends StatelessWidget {
  const _DoctorDetailHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: SizedBox(
        height: 40,
        child: Row(
          children: [
            IconButton(
              tooltip: 'Back',
              onPressed: () => Navigator.of(context).maybePop(),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Color(0xFF18191E),
                size: 26,
              ),
            ),
            const Expanded(
              child: Center(
                child: Text('Doctor Detail', style: AppTextStyles.screenTitle),
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }
}

class _DoctorSummary extends StatelessWidget {
  const _DoctorSummary({required this.doctor});

  final DoctorData doctor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DoctorImage(doctor: doctor, size: 96),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(doctor.name, style: AppTextStyles.doctorName),
              const SizedBox(height: 19),
              Text(doctor.specialty, style: AppTextStyles.doctorSpecialty),
              const SizedBox(height: 11),
              const DoctorRatingBadge(),
              const SizedBox(height: 12),
              const DoctorDistanceRow(),
            ],
          ),
        ),
      ],
    );
  }
}

class _AboutText extends StatelessWidget {
  const _AboutText();

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        style: AppTextStyles.detailBody,
        children: [
          TextSpan(
            text:
                'Lorem ipsum dolor sit amet, consectetur adipi elit,\nsed do eiusmod tempor incididunt ut laore et\ndolore magna aliqua. Ut enim ad minim veniam...',
          ),
          TextSpan(text: '\nRead more', style: AppTextStyles.detailReadMore),
        ],
      ),
    );
  }
}

class _DaySelector extends StatelessWidget {
  const _DaySelector({
    required this.days,
    required this.selectedDay,
    required this.onSelected,
  });

  final List<_AppointmentDay> days;
  final int selectedDay;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (context, index) => const SizedBox(width: 13),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => onSelected(index),
            child: _DayCard(day: days[index], selected: index == selectedDay),
          );
        },
      ),
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({required this.day, required this.selected});

  final _AppointmentDay day;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF3F82F6) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: selected ? const Color(0xFF3F82F6) : const Color(0xFFE1E1E1),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day.day,
            style: selected
                ? AppTextStyles.detailDaySelected
                : AppTextStyles.detailDay,
          ),
          const SizedBox(height: 9),
          Text(
            day.date,
            style: selected
                ? AppTextStyles.detailDateSelected
                : AppTextStyles.detailDate,
          ),
        ],
      ),
    );
  }
}

class _TimeGrid extends StatelessWidget {
  const _TimeGrid({
    required this.times,
    required this.selectedTime,
    required this.onSelected,
  });

  final List<_AppointmentTime> times;
  final int selectedTime;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: times.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 21,
        mainAxisSpacing: 28,
        childAspectRatio: 2.35,
      ),
      itemBuilder: (context, index) {
        final time = times[index];
        return GestureDetector(
          onTap: time.disabled ? null : () => onSelected(index),
          child: _TimeSlot(time: time, selected: index == selectedTime),
        );
      },
    );
  }
}

class _TimeSlot extends StatelessWidget {
  const _TimeSlot({required this.time, required this.selected});

  final _AppointmentTime time;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF3F82F6) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: selected ? const Color(0xFF3F82F6) : const Color(0xFFAFCBFF),
        ),
      ),
      child: Text(
        time.label,
        style: selected
            ? AppTextStyles.detailTimeSelected
            : time.disabled
            ? AppTextStyles.detailTimeDisabled
            : AppTextStyles.detailTime,
      ),
    );
  }
}

class _BookAppointmentButton extends StatelessWidget {
  const _BookAppointmentButton({required this.booked, required this.onPressed});

  final bool booked;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 57,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF3F82F6),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(29),
          ),
        ),
        child: Text(
          booked ? 'Appointment booked' : 'Book Appointment',
          style: AppTextStyles.primaryButton,
        ),
      ),
    );
  }
}

class _AppointmentDay {
  const _AppointmentDay({
    required this.day,
    required this.date,
    this.selected = false,
  });

  final String day;
  final String date;
  final bool selected;
}

class _AppointmentTime {
  const _AppointmentTime(
    this.label, {
    this.selected = false,
    this.disabled = false,
  });

  final String label;
  final bool selected;
  final bool disabled;
}
