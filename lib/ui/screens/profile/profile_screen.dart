import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/services/auth_service.dart';
import 'package:healthcare/services/healthcare_activity_service.dart';
import 'package:healthcare/services/profile_service.dart';
import 'package:healthcare/ui/screens/profile/edit_profile_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';
import 'package:healthcare/ui/widgets/app_bottom_navigation.dart';

class AppointmentDetailScreen extends StatelessWidget {
  const AppointmentDetailScreen({super.key, required this.appointments});

  final List<String> appointments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scheduled Appointments'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF223A6A),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your upcoming appointments',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            if (appointments.isEmpty)
              const Text('No appointments scheduled yet.')
            else
              Expanded(
                child: ListView.builder(
                  itemCount: appointments.length,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: const Icon(
                          Icons.calendar_today,
                          color: Color(0xFF3F82F6),
                        ),
                        title: Text(appointments[index]),
                        subtitle: const Text('Scheduled appointment'),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class FaqDetailScreen extends StatelessWidget {
  const FaqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = <_FaqItem>[
      const _FaqItem(
        question: 'How do I book an appointment?',
        answer:
            'Open a doctor profile, choose a day and time, then tap Book Appointment.',
      ),
      const _FaqItem(
        question: 'Can I view my appointment history?',
        answer: 'Yes. Your recent bookings appear here and on the home screen.',
      ),
      const _FaqItem(
        question: 'How do I track my medication orders?',
        answer:
            'Visit the pharmacy screen and open your cart to review current orders.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQs'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF223A6A),
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: faqs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final faq = faqs[index];
          return Card(
            child: ExpansionTile(
              title: Text(faq.question),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(faq.answer),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isEditing = false;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  bool _remindersEnabled = true;
  bool _privateModeEnabled = false;
  List<String> _appointments = <String>[];

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final name = await ProfileService.getName();
    final email = await ProfileService.getEmail();
    final reminders = await ProfileService.getHealthRemindersEnabled();
    final privateMode = await ProfileService.getPrivateModeEnabled();
    final appointments = await HealthcareActivityService.getAppointments();

    if (!mounted) {
      return;
    }

    setState(() {
      _nameController.text = name;
      _emailController.text = email;
      _remindersEnabled = reminders;
      _privateModeEnabled = privateMode;
      _appointments = appointments;
    });
  }

  Future<void> _saveProfile() async {
    await ProfileService.saveProfile(
      name: _nameController.text.trim().isEmpty
          ? 'Ruchita'
          : _nameController.text.trim(),
      email: _emailController.text.trim().isEmpty
          ? 'ruchita@example.com'
          : _emailController.text.trim(),
    );
    await ProfileService.saveSettings(
      remindersEnabled: _remindersEnabled,
      privateModeEnabled: _privateModeEnabled,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  30,
                  66,
                  30,
                  MediaQuery.of(context).padding.bottom + 112,
                ),
                child: Column(
                  children: [
                    _ProfileHeader(
                      isEditing: _isEditing,
                      nameController: _nameController,
                      emailController: _emailController,
                      onToggleEdit: () async {
                        if (_isEditing) {
                          await _saveProfile();
                        }
                        setState(() => _isEditing = !_isEditing);
                      },
                    ),
                    const SizedBox(height: 30),
                    const _ProfileStats(),
                    const SizedBox(height: 20),
                    _ProfileSettings(
                      remindersEnabled: _remindersEnabled,
                      privateModeEnabled: _privateModeEnabled,
                      onRemindersChanged: (value) {
                        setState(() => _remindersEnabled = value);
                      },
                      onPrivateModeChanged: (value) {
                        setState(() => _privateModeEnabled = value);
                      },
                      onSave: _saveProfile,
                    ),
                    const SizedBox(height: 12),
                    _ProfileMenu(
                      onEditPressed: () {
                        Navigator.of(context).push<bool>(
                          MaterialPageRoute<bool>(
                            builder: (context) => const EditProfileScreen(),
                          ),
                        );
                      },
                      onAppointmentsPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => AppointmentDetailScreen(
                              appointments: _appointments,
                            ),
                          ),
                        );
                      },
                      onFaqsPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => const FaqDetailScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: const AppBottomNavigation(
                activeTab: AppBottomNavTab.profile,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.isEditing,
    required this.nameController,
    required this.emailController,
    required this.onToggleEdit,
  });

  final bool isEditing;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final VoidCallback onToggleEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFF4EAEA), width: 2),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFFD0BB), Color(0xFF8CB7D9)],
                ),
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 58),
            ),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF3F82F6),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.edit, color: Colors.white, size: 18),
                onPressed: onToggleEdit,
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        if (isEditing)
          Column(
            children: [
              SizedBox(
                width: 220,
                child: TextField(
                  controller: nameController,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.profileName,
                  decoration: const InputDecoration(
                    border: UnderlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: 260,
                child: TextField(
                  controller: emailController,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF777777),
                  ),
                  decoration: const InputDecoration(
                    border: UnderlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(vertical: 6),
                  ),
                ),
              ),
            ],
          )
        else
          Column(
            children: [
              Text(nameController.text, style: AppTextStyles.profileName),
              const SizedBox(height: 6),
              Text(
                emailController.text,
                style: const TextStyle(fontSize: 13, color: Color(0xFF777777)),
              ),
            ],
          ),
        const SizedBox(height: 10),
        TextButton(
          key: const ValueKey('edit-profile-toggle'),
          onPressed: onToggleEdit,
          child: Text(isEditing ? 'Update Profile' : 'Edit Profile'),
        ),
      ],
    );
  }
}

class _ProfileStats extends StatelessWidget {
  const _ProfileStats();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _ProfileStat(
            iconAsset: 'assets/icons/Heartbeat.png',
            label: 'Heart rate',
            value: '215bpm',
          ),
        ),
        _VerticalDivider(),
        Expanded(
          child: _ProfileStat(
            iconAsset: 'assets/icons/Fire.png',
            label: 'Calories',
            value: '756cal',
          ),
        ),
        _VerticalDivider(),
        Expanded(
          child: _ProfileStat(
            iconAsset: 'assets/icons/8542616_weight_icon 2.png',
            label: 'Weight',
            value: '103lbs',
          ),
        ),
      ],
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({
    required this.iconAsset,
    required this.label,
    required this.value,
  });

  final String iconAsset;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(iconAsset, width: 34, height: 34, fit: BoxFit.contain),
        const SizedBox(height: 22),
        Text(label, style: AppTextStyles.profileMetricLabel),
        const SizedBox(height: 12),
        Text(value, style: AppTextStyles.profileMetricValue),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 44, color: const Color(0xFFE0E8F7));
  }
}

class _ProfileSettings extends StatelessWidget {
  const _ProfileSettings({
    required this.remindersEnabled,
    required this.privateModeEnabled,
    required this.onRemindersChanged,
    required this.onPrivateModeChanged,
    required this.onSave,
  });

  final bool remindersEnabled;
  final bool privateModeEnabled;
  final ValueChanged<bool> onRemindersChanged;
  final ValueChanged<bool> onPrivateModeChanged;
  final Future<void> Function() onSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          SwitchListTile.adaptive(
            dense: true,
            contentPadding: EdgeInsets.zero,
            title: const Text('Health reminders'),
            subtitle: const Text('Get reminders for your care plan'),
            value: remindersEnabled,
            onChanged: onRemindersChanged,
          ),
          const Divider(height: 1),
          SwitchListTile.adaptive(
            dense: true,
            contentPadding: EdgeInsets.zero,
            title: const Text('Private mode'),
            subtitle: const Text('Hide your profile from others'),
            value: privateModeEnabled,
            onChanged: onPrivateModeChanged,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () async {
                await onSave();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profile updated')),
                  );
                }
              },
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF3F82F6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Save settings'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaqItem {
  const _FaqItem({required this.question, required this.answer});

  final String question;
  final String answer;
}

class _ProfileMenu extends StatelessWidget {
  const _ProfileMenu({
    required this.onEditPressed,
    required this.onAppointmentsPressed,
    required this.onFaqsPressed,
  });

  final VoidCallback onEditPressed;
  final VoidCallback onAppointmentsPressed;
  final VoidCallback onFaqsPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ProfileMenuItem(
          icon: Icons.edit_note_outlined,
          label: 'Edit Profile',
          onTap: onEditPressed,
        ),
        const _ProfileMenuItem(icon: Icons.favorite_border, label: 'My Saved'),
        _ProfileMenuItem(
          icon: Icons.list_alt_outlined,
          label: 'Appointment',
          onTap: onAppointmentsPressed,
        ),
        const _ProfileMenuItem(
          icon: Icons.account_balance_wallet_outlined,
          label: 'Payment Method',
        ),
        _ProfileMenuItem(
          icon: Icons.chat_bubble_outline,
          label: 'FAQs',
          onTap: onFaqsPressed,
        ),

        _ProfileMenuItem(
          icon: Icons.logout,
          label: 'Logout',
          showDivider: false,
          onTap: () async {
            await AuthService.logout();

            if (!context.mounted) {
              return;
            }

            Navigator.pushNamedAndRemoveUntil(
              context,
              '/sign-in',
              (route) => false,
            );
          },
        ),
      ],
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.label,
    this.showDivider = true,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool showDivider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 70,
            child: Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE9EFFF),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: const Color(0xFF3F82F6), size: 25),
                ),
                const SizedBox(width: 18),
                Expanded(child: Text(label, style: AppTextStyles.profileMenu)),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF777777),
                  size: 33,
                ),
              ],
            ),
          ),
        ),
        if (showDivider) const Divider(color: Color(0xFFE0E8F7), height: 1),
      ],
    );
  }
}
