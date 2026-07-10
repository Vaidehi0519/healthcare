import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/screens/top_doctors/doctor_detail_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class TopDoctorsScreen extends StatelessWidget {
  const TopDoctorsScreen({super.key});

  static const List<DoctorData> _doctors = [
    DoctorData(
      name: 'Dr. Rishi',
      specialty: 'Chardiologist',
      imageAsset: 'assets/onboarding_doctor_male.png',
      backgroundColor: Color(0xFFEAF3F7),
    ),
    DoctorData(
      name: 'Dr. Vaamana',
      specialty: 'Dentists',
      imageAsset: 'assets/onboarding_doctor_female.png',
      backgroundColor: Color(0xFF78C7D2),
    ),
    DoctorData(
      name: 'Dr. Nallarasi',
      specialty: 'Orthopaedic',
      imageAsset:
          'assets/young-woman-doctor-white-coat-with-stethoscope-pointing-with-index-finger-side-with-serious-face-standing-orange-wall-removebg-preview 1.png',
      backgroundColor: Color(0xFFB3CFDB),
    ),
    DoctorData(
      name: 'Dr. Nihal',
      specialty: 'Chardiologist',
      imageAsset: 'assets/onboarding_doctor_female.png',
      backgroundColor: Color(0xFFFFF8EE),
    ),
    DoctorData(
      name: 'Dr. Rishita',
      specialty: 'Chardiologist',
      imageAsset: 'assets/onboarding_doctor_female.png',
      backgroundColor: Color(0xFFD7D1DE),
    ),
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
              const _TopDoctorsHeader(),
              const SizedBox(height: 50),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 30),
                  itemCount: _doctors.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 40),
                  itemBuilder: (context, index) {
                    return _DoctorCard(doctor: _doctors[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopDoctorsHeader extends StatelessWidget {
  const _TopDoctorsHeader();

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
                child: Text('Top Doctors', style: AppTextStyles.screenTitle),
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }
}

class _DoctorCard extends StatelessWidget {
  const _DoctorCard({required this.doctor});

  final DoctorData doctor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(5),
      child: InkWell(
        borderRadius: BorderRadius.circular(5),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => DoctorDetailScreen(doctor: doctor),
            ),
          );
        },
        child: Container(
          height: 121,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: const Color(0xFFE1E1E1)),
          ),
          padding: const EdgeInsets.fromLTRB(9, 8, 14, 8),
          child: Row(
            children: [
              DoctorImage(doctor: doctor),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(doctor.name, style: AppTextStyles.doctorName),
                    const SizedBox(height: 11),
                    Text(
                      doctor.specialty,
                      style: AppTextStyles.doctorSpecialty,
                    ),
                    const SizedBox(height: 8),
                    const DoctorRatingBadge(),
                    const SizedBox(height: 8),
                    const DoctorDistanceRow(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DoctorImage extends StatelessWidget {
  const DoctorImage({super.key, required this.doctor, this.size = 96});

  final DoctorData doctor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Container(
        width: size,
        height: size,
        color: doctor.backgroundColor,
        alignment: Alignment.bottomCenter,
        child: Image.asset(
          doctor.imageAsset,
          height: doctor.name == 'Dr. Rishi' ? size + 22 : size + 12,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class DoctorRatingBadge extends StatelessWidget {
  const DoctorRatingBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 19,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFDCE9FF),
        borderRadius: BorderRadius.circular(3),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, color: Color(0xFF3F82F6), size: 14),
          SizedBox(width: 4),
          Text('4.7', style: AppTextStyles.doctorRating),
        ],
      ),
    );
  }
}

class DoctorDistanceRow extends StatelessWidget {
  const DoctorDistanceRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.location_on, color: Color(0xFFA6A6A6), size: 17),
        SizedBox(width: 4),
        Text('800m away', style: AppTextStyles.doctorDistance),
      ],
    );
  }
}

class DoctorData {
  const DoctorData({
    required this.name,
    required this.specialty,
    required this.imageAsset,
    required this.backgroundColor,
  });

  final String name;
  final String specialty;
  final String imageAsset;
  final Color backgroundColor;
}
