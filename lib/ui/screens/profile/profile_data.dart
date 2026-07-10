import 'package:flutter/material.dart';
import 'package:healthcare/ui/screens/home/health_article.dart';
import 'package:healthcare/ui/screens/top_doctors/top_doctors_screen.dart';

class ProfileAppointment {
  const ProfileAppointment({
    required this.id,
    required this.doctor,
    required this.dateLabel,
    required this.timeLabel,
    required this.status,
  });

  final String id;
  final DoctorData doctor;
  final String dateLabel;
  final String timeLabel;
  final ProfileAppointmentStatus status;
}

enum ProfileAppointmentStatus { upcoming, completed, cancelled }

class ProfilePaymentMethod {
  const ProfilePaymentMethod({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isDefault = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final ProfilePaymentIcon icon;
  final bool isDefault;

  ProfilePaymentMethod copyWith({bool? isDefault}) {
    return ProfilePaymentMethod(
      id: id,
      title: title,
      subtitle: subtitle,
      icon: icon,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}

enum ProfilePaymentIcon { card, wallet, cash }

class ProfileFaq {
  const ProfileFaq({required this.question, required this.answer});

  final String question;
  final String answer;
}

const List<DoctorData> kSavedDoctors = [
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
];

List<HealthArticle> get kSavedArticles =>
    kHealthArticles.where((article) => article.bookmarked).toList();

const List<ProfileAppointment> kProfileAppointments = [
  ProfileAppointment(
    id: 'apt-1',
    doctor: DoctorData(
      name: 'Dr. Rishi',
      specialty: 'Chardiologist',
      imageAsset: 'assets/onboarding_doctor_male.png',
      backgroundColor: Color(0xFFEAF3F7),
    ),
    dateLabel: 'Wed, Jul 23',
    timeLabel: '02:00 PM',
    status: ProfileAppointmentStatus.upcoming,
  ),
  ProfileAppointment(
    id: 'apt-2',
    doctor: DoctorData(
      name: 'Dr. Vaamana',
      specialty: 'Dentists',
      imageAsset: 'assets/onboarding_doctor_female.png',
      backgroundColor: Color(0xFF78C7D2),
    ),
    dateLabel: 'Mon, Jul 15',
    timeLabel: '10:00 AM',
    status: ProfileAppointmentStatus.completed,
  ),
];

List<ProfilePaymentMethod> get kProfilePaymentMethods => [
  const ProfilePaymentMethod(
    id: 'visa',
    title: 'Visa card',
    subtitle: '**** **** **** 2894',
    icon: ProfilePaymentIcon.card,
    isDefault: true,
  ),
  const ProfilePaymentMethod(
    id: 'wallet',
    title: 'Healthcare wallet',
    subtitle: 'Balance available',
    icon: ProfilePaymentIcon.wallet,
  ),
  const ProfilePaymentMethod(
    id: 'cod',
    title: 'Cash on delivery',
    subtitle: 'Pay when your order arrives',
    icon: ProfilePaymentIcon.cash,
  ),
];

const List<ProfileFaq> kProfileFaqs = [
  ProfileFaq(
    question: 'How do I book a doctor appointment?',
    answer:
        'Open Top Doctors from Home, choose a specialist, pick an available date '
        'and time, then tap Book Appointment to confirm.',
  ),
  ProfileFaq(
    question: 'Can I order medicine without a prescription?',
    answer:
        'Over-the-counter products can be ordered directly. Prescription medicines '
        'require you to upload a valid prescription before checkout.',
  ),
  ProfileFaq(
    question: 'How do I track my pharmacy order?',
    answer:
        'After payment, use Track Order on the success screen to follow packing, '
        'dispatch, and delivery updates in real time.',
  ),
  ProfileFaq(
    question: 'How do I update my payment method?',
    answer:
        'Go to Profile > Payment Method, select your preferred option, and mark it '
        'as default for future pharmacy and appointment payments.',
  ),
  ProfileFaq(
    question: 'What should I do in a medical emergency?',
    answer:
        'Use the Ambulance option on Home for emergency actions, or call your local '
        'emergency number immediately for life-threatening situations.',
  ),
];
