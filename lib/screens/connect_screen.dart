import 'dart:async';

import 'package:flutter/material.dart';

import 'control_screen.dart';

const _background = Color(0xFF080C12);
const _surface = Color(0xFF111923);
const _surfaceRaised = Color(0xFF18232E);
const _border = Color(0xFF263440);
const _neonGreen = Color(0xFF39FF14);
const _electricBlue = Color(0xFF00C8F0);
const _mutedText = Color(0xFF93A2AE);

enum _ConnectionStatus {
  notConnected,
  connecting,
  connected,
  failed,
}

class ConnectScreen extends StatefulWidget {
  const ConnectScreen({super.key});

  @override
  State<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends State<ConnectScreen> {
  _ConnectionStatus _wifiStatus = _ConnectionStatus.notConnected;

  Future<void> _simulateWifiConnection({bool fail = false}) async {
    if (_wifiStatus == _ConnectionStatus.connecting) return;

    setState(() {
      _wifiStatus = _ConnectionStatus.connecting;
    });
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;

    setState(() {
      _wifiStatus =
          fail ? _ConnectionStatus.failed : _ConnectionStatus.connected;
    });
  }

  void _openController() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ControlScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWideLayout = constraints.maxWidth >= 760;
            final horizontalPadding = constraints.maxWidth < 420 ? 18.0 : 32.0;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1040),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 32),
                      _buildIntro(),
                      const SizedBox(height: 24),
                      if (isWideLayout)
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(child: _buildWifiCard()),
                              const SizedBox(width: 18),
                              Expanded(child: _buildBluetoothCard()),
                            ],
                          ),
                        )
                      else ...[
                        _buildWifiCard(),
                        const SizedBox(height: 16),
                        _buildBluetoothCard(),
                      ],
                      const SizedBox(height: 20),
                      _buildDemoNotice(),
                      const SizedBox(height: 24),
                      _buildControllerButton(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: _surfaceRaised,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _border),
          ),
          child: const Icon(
            Icons.smart_toy_outlined,
            color: _neonGreen,
            size: 26,
          ),
        ),
        const SizedBox(width: 13),
        const Expanded(
          child: Text(
            'ALPHA BOT',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFF17251C),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _neonGreen.withValues(alpha: 0.4)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.science_outlined, color: _neonGreen, size: 16),
              SizedBox(width: 7),
              Text(
                'DEMO MODE',
                style: TextStyle(
                  color: _neonGreen,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIntro() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Device connection',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Choose how you would connect to your robot.',
          style: TextStyle(color: _mutedText, fontSize: 15, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildWifiCard() {
    final statusColor = _statusColor(_wifiStatus);
    final isConnecting = _wifiStatus == _ConnectionStatus.connecting;

    return _ConnectionCard(
      accent: _neonGreen,
      icon: Icons.wifi_rounded,
      title: 'Wi-Fi',
      description: 'Connect to the robot control network.',
      status: _statusLabel(_wifiStatus),
      statusColor: statusColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: _background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _border),
            ),
            child: const Row(
              children: [
                Icon(Icons.router_rounded, color: _neonGreen, size: 19),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'ROBOT_CONTROL',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                Text(
                  'NETWORK',
                  style: TextStyle(
                    color: _mutedText,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: isConnecting ? null : () => _simulateWifiConnection(),
            style: FilledButton.styleFrom(
              backgroundColor: _neonGreen,
              foregroundColor: Colors.black,
              disabledBackgroundColor: _surfaceRaised,
              disabledForegroundColor: _mutedText,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: isConnecting
                ? const SizedBox.square(
                    dimension: 17,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: _mutedText,
                    ),
                  )
                : const Icon(Icons.wifi_find_rounded, size: 19),
            label: Text(isConnecting ? 'CONNECTING...' : 'SIMULATE CONNECTION'),
          ),
          if (_wifiStatus != _ConnectionStatus.connecting) ...[
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () => _simulateWifiConnection(fail: true),
                style: TextButton.styleFrom(foregroundColor: _mutedText),
                child: const Text('SIMULATE CONNECTION FAILURE'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBluetoothCard() {
    return _ConnectionCard(
      accent: _electricBlue,
      icon: Icons.bluetooth_rounded,
      title: 'Bluetooth',
      description: 'Pairing support is not configured yet.',
      status: 'NOT CONFIGURED',
      statusColor: _electricBlue,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _border),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded, color: _electricBlue, size: 20),
            SizedBox(width: 11),
            Expanded(
              child: Text(
                'Bluetooth pairing is not available in this demo.',
                style: TextStyle(color: _mutedText, height: 1.45),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDemoNotice() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF101A20),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.shield_outlined, color: _electricBlue, size: 20),
          SizedBox(width: 11),
          Expanded(
            child: Text(
              'Demo mode only — connection states are simulated. No wireless '
              'commands or robot movement are sent.',
              style: TextStyle(color: _mutedText, fontSize: 12, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControllerButton() {
    return SizedBox(
      height: 54,
      child: OutlinedButton.icon(
        onPressed: _openController,
        style: OutlinedButton.styleFrom(
          foregroundColor: _neonGreen,
          side: BorderSide(color: _neonGreen.withValues(alpha: 0.7)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        icon: const Icon(Icons.gamepad_rounded),
        label: const Text(
          'OPEN CONTROLLER',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1),
        ),
      ),
    );
  }
}

class _ConnectionCard extends StatelessWidget {
  const _ConnectionCard({
    required this.accent,
    required this.icon,
    required this.title,
    required this.description,
    required this.status,
    required this.statusColor,
    required this.child,
  });

  final Color accent;
  final IconData icon;
  final String title;
  final String description;
  final String status;
  final Color statusColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: accent, size: 25),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (status == 'CONNECTING') ...[
                      SizedBox.square(
                        dimension: 10,
                        child: CircularProgressIndicator(
                          strokeWidth: 1.5,
                          color: statusColor,
                        ),
                      ),
                      const SizedBox(width: 7),
                    ] else ...[
                      Icon(
                        status == 'CONNECTED'
                            ? Icons.check_circle_rounded
                            : status == 'CONNECTION FAILED'
                                ? Icons.error_rounded
                                : Icons.circle,
                        color: statusColor,
                        size: 9,
                      ),
                      const SizedBox(width: 7),
                    ],
                    Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.7,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Text(
              description,
              style: const TextStyle(
                color: _mutedText,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

String _statusLabel(_ConnectionStatus status) {
  switch (status) {
    case _ConnectionStatus.notConnected:
      return 'NOT CONNECTED';
    case _ConnectionStatus.connecting:
      return 'CONNECTING';
    case _ConnectionStatus.connected:
      return 'CONNECTED';
    case _ConnectionStatus.failed:
      return 'CONNECTION FAILED';
  }
}

Color _statusColor(_ConnectionStatus status) {
  switch (status) {
    case _ConnectionStatus.notConnected:
      return _mutedText;
    case _ConnectionStatus.connecting:
      return _electricBlue;
    case _ConnectionStatus.connected:
      return _neonGreen;
    case _ConnectionStatus.failed:
      return const Color(0xFFFF7889);
  }
}
