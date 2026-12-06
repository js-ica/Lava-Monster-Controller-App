import 'dart:math' as math;

import 'package:flutter/material.dart';

const _background = Color(0xFF080C12);
const _surface = Color(0xFF111923);
const _surfaceRaised = Color(0xFF18232E);
const _border = Color(0xFF263440);
const _neonGreen = Color(0xFF39FF14);
const _electricBlue = Color(0xFF00C8F0);
const _mutedText = Color(0xFF93A2AE);

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  String _lastAction = 'Ready for local preview';

  void _previewAction(String action) {
    setState(() {
      _lastAction = '$action selected';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWideLayout = constraints.maxWidth >= 680;

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: constraints.maxWidth < 420 ? 12 : 24,
                vertical: constraints.maxHeight < 420 ? 8 : 16,
              ),
              child: Column(
                children: [
                  _buildHeader(isCompact: constraints.maxHeight < 420),
                  const SizedBox(height: 16),
                  Expanded(
                    child: isWideLayout
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 3,
                                child: _buildMovementPanel(),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                flex: 2,
                                child: _buildServoPanel(),
                              ),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 5,
                                child: _buildMovementPanel(),
                              ),
                              const SizedBox(height: 12),
                              Expanded(
                                flex: 3,
                                child: _buildServoPanel(),
                              ),
                            ],
                          ),
                  ),
                  const SizedBox(height: 10),
                  _buildFooter(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader({required bool isCompact}) {
    return Row(
      children: [
        Container(
          width: isCompact ? 38 : 46,
          height: isCompact ? 38 : 46,
          decoration: BoxDecoration(
            color: _surfaceRaised,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: _border),
          ),
          child: const Icon(
            Icons.smart_toy_outlined,
            color: _neonGreen,
            size: 25,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ALPHA BOT',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isCompact ? 20 : 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'ROBOTICS CONTROL',
                style: TextStyle(
                  color: _mutedText,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.6,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? 10 : 14,
            vertical: isCompact ? 8 : 10,
          ),
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.bluetooth_disabled,
                color: _electricBlue,
                size: 18,
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'BLUETOOTH',
                    style: TextStyle(
                      color: _mutedText,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'NOT CONNECTED',
                    style: TextStyle(
                      color: _electricBlue.withValues(alpha: 0.9),
                      fontSize: isCompact ? 9 : 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMovementPanel() {
    return _DashboardPanel(
      title: 'MOVEMENT',
      subtitle: 'DIRECTIONAL CONTROL',
      accent: _neonGreen,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final padSize = math.min(
            constraints.maxWidth,
            constraints.maxHeight,
          );
          final keySize = (padSize / 3.45).clamp(54.0, 88.0);
          final gap = (keySize * 0.1).clamp(6.0, 9.0);

          return Center(
            child: SizedBox(
              width: padSize,
              height: padSize,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildMovementRow(
                    keySize: keySize,
                    gap: gap,
                    left: const SizedBox.square(dimension: 1),
                    center: _movementButton(
                      icon: Icons.keyboard_arrow_up_rounded,
                      label: 'UP',
                      action: 'Forward',
                      accent: _neonGreen,
                    ),
                    right: const SizedBox.square(dimension: 1),
                  ),
                  SizedBox(height: gap),
                  _buildMovementRow(
                    keySize: keySize,
                    gap: gap,
                    left: _movementButton(
                      icon: Icons.keyboard_arrow_left_rounded,
                      label: 'LEFT',
                      action: 'Left',
                      accent: _electricBlue,
                    ),
                    center: _stopButton(keySize),
                    right: _movementButton(
                      icon: Icons.keyboard_arrow_right_rounded,
                      label: 'RIGHT',
                      action: 'Right',
                      accent: _electricBlue,
                    ),
                  ),
                  SizedBox(height: gap),
                  _buildMovementRow(
                    keySize: keySize,
                    gap: gap,
                    left: const SizedBox.square(dimension: 1),
                    center: _movementButton(
                      icon: Icons.keyboard_arrow_down_rounded,
                      label: 'DOWN',
                      action: 'Backward',
                      accent: _neonGreen,
                    ),
                    right: const SizedBox.square(dimension: 1),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMovementRow({
    required double keySize,
    required double gap,
    required Widget left,
    required Widget center,
    required Widget right,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(width: keySize, height: keySize, child: left),
        SizedBox(width: gap),
        SizedBox(width: keySize, height: keySize, child: center),
        SizedBox(width: gap),
        SizedBox(width: keySize, height: keySize, child: right),
      ],
    );
  }

  Widget _movementButton({
    required IconData icon,
    required String label,
    required String action,
    required Color accent,
  }) {
    return _ControlButton(
      label: label,
      icon: icon,
      accent: accent,
      onPressed: () => _previewAction(action),
    );
  }

  Widget _stopButton(double size) {
    return SizedBox(
      width: size * 0.82,
      height: size * 0.82,
      child: Material(
        color: const Color(0xFF2A2024),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFF80505A)),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => _previewAction('Stop'),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.stop_rounded, color: Color(0xFFFF7889), size: 30),
              SizedBox(height: 2),
              Text(
                'STOP',
                style: TextStyle(
                  color: Color(0xFFFFA0AA),
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServoPanel() {
    return _DashboardPanel(
      title: 'SERVO CONTROL',
      subtitle: 'LOCAL PREVIEW',
      accent: _electricBlue,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final buttonHeight = (constraints.maxHeight * 0.62).clamp(
            68.0,
            132.0,
          );

          return Center(
            child: Row(
              children: [
                Expanded(
                  child: _ServoButton(
                    label: 'UP',
                    icon: Icons.keyboard_arrow_up_rounded,
                    height: buttonHeight,
                    onPressed: () => _previewAction('Servo up'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ServoButton(
                    label: 'DOWN',
                    icon: Icons.keyboard_arrow_down_rounded,
                    height: buttonHeight,
                    onPressed: () => _previewAction('Servo down'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      children: [
        const Icon(Icons.tune_rounded, color: _mutedText, size: 15),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            _lastAction.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _mutedText,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.9,
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'SIMULATION MODE',
          style: TextStyle(
            color: _neonGreen,
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}

class _DashboardPanel extends StatelessWidget {
  const _DashboardPanel({
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Color accent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
                width: 3,
                height: 28,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: _mutedText,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.label,
    required this.icon,
    required this.accent,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color accent;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _surfaceRaised,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: BorderSide(color: accent.withValues(alpha: 0.55)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(17),
        onTap: onPressed,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: accent, size: 34),
            Text(
              label,
              style: TextStyle(
                color: accent,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServoButton extends StatelessWidget {
  const _ServoButton({
    required this.label,
    required this.icon,
    required this.height,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final double height;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Material(
        color: _surfaceRaised,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: _electricBlue.withValues(alpha: 0.55)),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: _electricBlue, size: 38),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
