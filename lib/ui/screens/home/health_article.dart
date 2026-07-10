class HealthArticle {
  const HealthArticle({
    required this.id,
    required this.title,
    required this.date,
    required this.imageAsset,
    required this.body,
    this.readMinutes = 5,
    this.bookmarked = false,
  });

  final String id;
  final String title;
  final String date;
  final String imageAsset;
  final String body;
  final int readMinutes;
  final bool bookmarked;

  HealthArticle copyWith({bool? bookmarked}) {
    return HealthArticle(
      id: id,
      title: title,
      date: date,
      imageAsset: imageAsset,
      body: body,
      readMinutes: readMinutes,
      bookmarked: bookmarked ?? this.bookmarked,
    );
  }
}

const List<HealthArticle> kHealthArticles = [
  HealthArticle(
    id: 'fruits',
    title:
        'The 25 Healthiest Fruits You Can\nEat, According to a Nutritionist',
    date: 'Jun 10, 20223',
    imageAsset: 'assets/home1.png',
    bookmarked: true,
    body:
        'Fruits are packed with vitamins, fiber, and antioxidants that support '
        'heart health, digestion, and immunity. Nutritionists recommend eating '
        'a colorful variety each day — berries for antioxidants, citrus for '
        'vitamin C, and bananas for potassium. Pair fruit with protein or healthy '
        'fats to keep blood sugar steady and stay fuller longer.',
  ),
  HealthArticle(
    id: 'covid-impact-1',
    title: 'The Impact of COVID-19 on\nHealthcare Systems',
    date: 'Jul 10, 2023',
    imageAsset: 'assets/home2.png',
    body:
        'The pandemic reshaped how hospitals manage capacity, telehealth adoption, '
        'and supply chains. Many systems invested in remote monitoring and digital '
        'triage to reduce emergency room congestion while keeping vulnerable patients '
        'safe at home.',
  ),
  HealthArticle(
    id: 'covid-impact-2',
    title: 'The Impact of COVID-19 on\nHealthcare Systems',
    date: 'Jul 10, 2023',
    imageAsset: 'assets/home2.png',
    body:
        'Long-term effects include workforce burnout, delayed preventive care, and '
        'a renewed focus on public health infrastructure. Patients are now more '
        'likely to use apps for appointments, prescriptions, and follow-up care.',
  ),
  HealthArticle(
    id: 'sleep',
    title: '5 Simple Habits for\nBetter Sleep',
    date: 'Aug 2, 2023',
    imageAsset: 'assets/home1.png',
    body:
        'Consistent bedtimes, limiting screens before sleep, and keeping your room '
        'cool and dark can dramatically improve rest quality. Avoid heavy meals and '
        'caffeine late in the day, and try a short wind-down routine to signal your '
        'body that it is time to sleep.',
  ),
  HealthArticle(
    id: 'blood-pressure',
    title: 'Understanding Your\nBlood Pressure Readings',
    date: 'Aug 18, 2023',
    imageAsset: 'assets/home2.png',
    body:
        'Blood pressure is recorded as two numbers: systolic over diastolic. '
        'Readings below 120/80 mmHg are generally considered normal. Track trends '
        'over time rather than a single measurement, and consult your doctor if '
        'readings stay elevated.',
  ),
  HealthArticle(
    id: 'warning-signs',
    title: 'When to See a Doctor:\nWarning Signs',
    date: 'Sep 5, 2023',
    imageAsset: 'assets/home1.png',
    body:
        'Seek medical attention for chest pain, sudden weakness, difficulty breathing, '
        'high fever that does not respond to medication, or symptoms that worsen '
        'quickly. Early evaluation often leads to better outcomes and peace of mind.',
  ),
];

class HomeSearchSuggestion {
  const HomeSearchSuggestion({
    required this.label,
    required this.keywords,
    required this.icon,
    required this.route,
  });

  final String label;
  final List<String> keywords;
  final String icon;
  final String? route;

  bool matches(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return false;
    }

    return keywords.any((keyword) => normalized.contains(keyword));
  }
}

const List<HomeSearchSuggestion> kHomeSearchSuggestions = [
  HomeSearchSuggestion(
    label: 'Top Doctors',
    keywords: ['doctor', 'dr', 'cardio', 'dentist', 'specialist'],
    icon: 'assets/icons/Doctor.png',
    route: '/top-doctors',
  ),
  HomeSearchSuggestion(
    label: 'Pharmacy',
    keywords: [
      'pharmacy',
      'drug',
      'medicine',
      'panadol',
      'prescription',
      'tablet',
    ],
    icon: 'assets/icons/Pharmacy.png',
    route: '/pharmacy',
  ),
  HomeSearchSuggestion(
    label: 'Ambulance',
    keywords: ['ambulance', 'emergency', '911', 'help', 'urgent'],
    icon: 'assets/icons/Ambulance.png',
    route: null,
  ),
];
