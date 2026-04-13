import 'package:flutter/material.dart';
import 'package:rrt_sos/widgets/rrt_shared_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _alertActive = false;
  bool _loading = false;

  Future<void> _toggleAlert() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 600));
    setState(() {
      _alertActive = !_alertActive;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Uses the public shared header — no stepLabel on home
            const RrtHeader(),
            Expanded(
              child: _buildBody(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          _StatusCard(active: _alertActive),
          const SizedBox(height: 32),
          _SosButton(
            active: _alertActive,
            loading: _loading,
            onTap: _toggleAlert,
          ),
          const SizedBox(height: 32),
          _buildInfoTiles(),
          const SizedBox(height: 24),
          // Uses the public shared header (second occurrence, e.g. section title area)
          const RrtHeader(),
          const SizedBox(height: 24),
          _buildRecentActivity(),
        ],
      ),
    );
  }

  Widget _buildInfoTiles() {
    return Row(
      children: [
        Expanded(
          child: _InfoTile(
            icon: Icons.people_outline,
            label: 'Team',
            value: '12 members',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _InfoTile(
            icon: Icons.location_on_outlined,
            label: 'Zone',
            value: 'Central',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _InfoTile(
            icon: Icons.notifications_outlined,
            label: 'Alerts',
            value: _alertActive ? 'Active' : 'None',
            valueColor:
                _alertActive ? const Color(0xFFD32F2F) : Colors.green.shade700,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivity() {
    final items = [
      'Alert dispatched — Sector 4B',
      'Member joined: Priya S.',
      'Zone updated to Central',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Activity',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                const Icon(Icons.circle, size: 8, color: Color(0xFFD32F2F)),
                const SizedBox(width: 10),
                Expanded(child: Text(item, style: const TextStyle(fontSize: 14))),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusCard extends StatelessWidget {
  final bool active;

  const _StatusCard({required this.active});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: active
            ? const Color(0xFFD32F2F).withOpacity(0.1)
            : Colors.green.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: active ? const Color(0xFFD32F2F) : Colors.green.shade300,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            active ? Icons.warning_amber_rounded : Icons.check_circle_outline,
            color: active ? const Color(0xFFD32F2F) : Colors.green.shade700,
            size: 32,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                active ? 'Alert Active' : 'All Clear',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: active
                      ? const Color(0xFFD32F2F)
                      : Colors.green.shade700,
                ),
              ),
              Text(
                active
                    ? 'Emergency alert is broadcasting'
                    : 'No active emergencies',
                style: TextStyle(
                  fontSize: 13,
                  color: active
                      ? const Color(0xFFD32F2F).withOpacity(0.7)
                      : Colors.green.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SosButton extends StatelessWidget {
  final bool active;
  final bool loading;
  final VoidCallback onTap;

  const _SosButton({
    required this.active,
    required this.loading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: loading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 160,
        height: 160,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active ? const Color(0xFFD32F2F) : const Color(0xFFB71C1C),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD32F2F).withOpacity(active ? 0.5 : 0.25),
              blurRadius: active ? 32 : 16,
              spreadRadius: active ? 8 : 2,
            ),
          ],
        ),
        child: loading
            ? const CircularProgressIndicator(
                color: Colors.white, strokeWidth: 3)
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    active ? Icons.stop_rounded : Icons.sos,
                    color: Colors.white,
                    size: 48,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    active ? 'STOP' : 'SOS',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFFD32F2F), size: 24),
          const SizedBox(height: 6),
          Text(value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: valueColor ?? Colors.black87,
              )),
          const SizedBox(height: 2),
          Text(label,
              style:
                  const TextStyle(fontSize: 11, color: Colors.black54)),
        ],
      ),
    );
  }
}
