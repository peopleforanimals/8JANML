import 'package:flutter/material.dart';
import 'package:rrt_sos/widgets/rrt_shared_widgets.dart';

class TermsAndConditionsScreen extends StatefulWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  State<TermsAndConditionsScreen> createState() =>
      _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends State<TermsAndConditionsScreen> {
  bool _accepted = false;

  void _onAcceptChanged(bool? value) {
    setState(() => _accepted = value ?? false);
  }

  void _onContinue() {
    if (!_accepted) return;
    Navigator.of(context).pushNamed('/profile-create');
  }

  void _onBack() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Uses the public shared header with step indicator
            RrtHeader(stepLabel: '2 of 3'),
            Expanded(
              child: _buildContent(),
            ),
            // Uses the public shared bottom bar
            RrtBottomBar(
              primaryLabel: 'Accept & Continue',
              onPrimary: _onContinue,
              primaryEnabled: _accepted,
              secondaryLabel: 'Back',
              onSecondary: _onBack,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const Text(
            'Terms & Conditions',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFD32F2F),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Please read carefully before using RRT SOS.',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 24),
          _buildSection(
            '1. Purpose of the Application',
            'RRT SOS is designed to assist Rapid Response Team members in '
                'coordinating emergency responses. The app facilitates location '
                'sharing, alert broadcasting, and team communication during '
                'declared emergencies only.',
          ),
          _buildSection(
            '2. Data Collection & Privacy',
            'By using this application, you consent to the collection of your '
                'location data, device information, and usage patterns. This data '
                'is used solely for emergency coordination and is not shared with '
                'third parties except as required by law or in life-safety '
                'situations.',
          ),
          _buildSection(
            '3. Responsible Use',
            'This application must only be used for legitimate emergency '
                'response activities. Misuse, including false alerts or '
                'unauthorized access, may result in account suspension and legal '
                'consequences.',
          ),
          _buildSection(
            '4. Location Permissions',
            'The app requires continuous background location access to function '
                'correctly during active alerts. Revoking this permission will '
                'impair emergency coordination capabilities.',
          ),
          _buildSection(
            '5. Notifications',
            'Push notifications are used to deliver critical alert information. '
                'You must keep notifications enabled to receive timely emergency '
                'updates.',
          ),
          _buildSection(
            '6. Limitation of Liability',
            'RRT SOS is a coordination tool and does not replace official '
                'emergency services. The team behind this application is not '
                'liable for outcomes resulting from delayed responses, technical '
                'failures, or misuse of the application.',
          ),
          _buildSection(
            '7. Changes to Terms',
            'These terms may be updated periodically. Continued use of the '
                'application after updates constitutes acceptance of the revised '
                'terms.',
          ),
          const SizedBox(height: 24),
          _buildAcceptanceCheckbox(),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAcceptanceCheckbox() {
    return InkWell(
      onTap: () => _onAcceptChanged(!_accepted),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: _accepted,
              onChanged: _onAcceptChanged,
              activeColor: const Color(0xFFD32F2F),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 12),
                child: Text(
                  'I have read and agree to the Terms & Conditions and '
                  'Privacy Policy of RRT SOS.',
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
