  import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/esp_service.dart';

class ControlScreen extends StatefulWidget {
  final ESP32Service esp32Service;

  const ControlScreen({
    super.key,
    required this.esp32Service,
  });

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  @override
  void initState() {
    super.initState();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  Future<void> sendCommand(String command) async {
    try {
      await widget.esp32Service.sendCommand(command);
      debugPrint("Sent: $command");
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  Widget panel({
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(8),

      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9800).withValues(alpha: 0.25),
            blurRadius: 12,
            spreadRadius: 1,
          ),
        ],

        border: Border.all(
          color: const Color(0xFFFF9800),
          width: 1.5,
        ),
      ),

      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFFF9800),
              fontSize: 13,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 6),

          child,

        ],
      ),
    );
  }

  Widget controlButton(
    IconData icon,
    VoidCallback action, {
    Color color = const Color(0xFFFF9800),
  }) {
    return GestureDetector(
      onTap: action,
      child: Container(
        width: 48,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.black,
          size: 28,
        ),
      ),
    );
  }

  Widget servoPanel(String name) {
    return panel(
      title: name,
      child: Row(
        children: [
          controlButton(
            Icons.arrow_upward,
            () => sendCommand("${name.toLowerCase()}_up"),
          ),
          const SizedBox(width: 5),
          controlButton(
            Icons.arrow_downward,
            () => sendCommand("${name.toLowerCase()}_down"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080808),

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "🤖 LAVA MONSTER",
                    style: TextStyle(
                      color: Color(0xFFFF9800),
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        widget.esp32Service.isConnected
                            ? Icons.circle
                            : Icons.circle_outlined,
                        color: widget.esp32Service.isConnected
                            ? Colors.green
                            : Colors.red,
                        size: 12,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        widget.esp32Service.isConnected ? "ONLINE" : "OFFLINE",
                        style: TextStyle(
                          color: widget.esp32Service.isConnected
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // LEFT SIDE
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      servoPanel("LEFT ARM"),
                      const SizedBox(height: 10),
                      servoPanel("LEFT LEG"),
                    ],
                  ),

                  // MOVEMENT
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      panel(
                        title: "MOVEMENT",
                        child: Column(
                          children: [
                            controlButton(
                              Icons.keyboard_arrow_up,
                              () => sendCommand("forward"),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                controlButton(
                                  Icons.keyboard_arrow_left,
                                  () => sendCommand("left"),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  width: 60,
                                  height: 55,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.black, width: 3),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.6),
                                        blurRadius: 10,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: IconButton(
                                    onPressed: () => sendCommand("stop"),
                                    icon: const Icon(
                                      Icons.stop,
                                      color: Colors.white,
                                      size: 32,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                controlButton(
                                  Icons.keyboard_arrow_right,
                                  () => sendCommand("right"),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            controlButton(
                              Icons.keyboard_arrow_down,
                              () => sendCommand("backward"),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // RIGHT SIDE
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      servoPanel("RIGHT ARM"),
                      const SizedBox(height: 10),
                      servoPanel("RIGHT LEG"),
                    ],
                  ),
                ],
              ),
            ),

            const Text(
              "⚙ SYSTEM READY",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}