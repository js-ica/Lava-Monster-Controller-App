import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ESP32Service {
  static const String _keyEsp32Ip = 'esp32_ip';
  String? _esp32Ip;
  bool _isConnected = false;

  bool get isConnected => _isConnected;

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _esp32Ip = prefs.getString(_keyEsp32Ip);
  }

  Future<void> saveIpAddress(String ip) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyEsp32Ip, ip);
    _esp32Ip = ip;
  }

  String? get savedIpAddress => _esp32Ip;

  Future<bool> testConnection(String ip) async {
    try {
      final response = await http.get(
        Uri.parse('http://$ip/status'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 3));

      _isConnected = response.statusCode == 200;
      return _isConnected;
    } catch (e) {
      _isConnected = false;
      return false;
    }
  }

  Future<void> sendCommand(String command) async {
    if (_esp32Ip == null) {
      throw Exception('ESP32 IP not configured');
    }

    try {
      final response = await http.get(
        Uri.parse('http://$_esp32Ip/$command'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 3));

      if (response.statusCode != 200) {
        throw Exception('Command failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to send command: $e');
    }
  }

  Future<void> moveForward() async => await sendCommand('forward');
  Future<void> moveBackward() async => await sendCommand('backward');
  Future<void> turnLeft() async => await sendCommand('left');
  Future<void> turnRight() async => await sendCommand('right');
  Future<void> stop() async => await sendCommand('stop');
  Future<void> moveHand(String direction) async => await sendCommand('hand_$direction');
  Future<void> moveLeg(String direction) async => await sendCommand('leg_$direction');

  void disconnect() {
    _isConnected = false;
  }
}