import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lava_monster_controller/services/esp_service.dart';
import 'control_screen.dart';

class ConnectScreen extends StatefulWidget {
  const ConnectScreen({super.key});

  @override
  State<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends State<ConnectScreen> {
  final TextEditingController _ipController = TextEditingController();
  final ESP32Service _esp32Service = ESP32Service();
  bool _isConnecting = false;
  String? _errorMessage;
  String? _connectionStatus;

  @override
  void initState() {
    super.initState();
    _loadSavedIp();
  }

  Future<void> _loadSavedIp() async {
    await _esp32Service.initialize();
    if (_esp32Service.savedIpAddress != null) {
      _ipController.text = _esp32Service.savedIpAddress!;
    }
  }

  @override
  void dispose() {
    _ipController.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    if (_ipController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter ESP32 IP address';
      });
      return;
    }

    setState(() {
      _isConnecting = true;
      _errorMessage = null;
      _connectionStatus = 'Connecting...';
    });

    try {
      final isConnected = await _esp32Service.testConnection(_ipController.text);
      
      if (isConnected) {
        await _esp32Service.saveIpAddress(_ipController.text);
        setState(() {
          _connectionStatus = 'Connected ✅';
        });

        await Future.delayed(const Duration(milliseconds: 500));

        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ControlScreen(
                esp32Service: _esp32Service,
              ),
            ),
          );
        }
      } else {
        setState(() {
          _connectionStatus = 'Disconnected ❌';
          _errorMessage = 'Failed to connect to ESP32';
          _isConnecting = false;
        });
      }
    } catch (e) {
      setState(() {
        _connectionStatus = 'Disconnected ❌';
        _errorMessage = 'Connection error: $e';
        _isConnecting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        title: const Text('Connect to Lava Monster'),
        backgroundColor: const Color(0xFF0D0D0D),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.wifi_tethering,
              size: 100,
              color: Color(0xFFFF9800),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _ipController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'ESP32 IP Address',
                hintText: 'e.g., 192.168.1.55',
                filled: true,
                fillColor: Color(0xFF1A1A1A),
                labelStyle: TextStyle(
                  color: Color(0xFFFFD54F),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xFFFF9800),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xFFFFD54F),
                    width: 2,
                  ),
                ),
                prefixIcon: Icon(Icons.dns),
              ),
              keyboardType: TextInputType.number,
              enabled: !_isConnecting,
            ),
            const SizedBox(height: 20),
            if (_connectionStatus != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _connectionStatus!.contains('Connected')
                      ? Colors.green.shade900
                      : Colors.red.shade900,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _connectionStatus!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            if (_errorMessage != null)
              Container(
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                  color: Colors.red.shade900,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isConnecting ? null : _connect,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF9800),
                  foregroundColor: Colors.black,
                  elevation: 8,
                ),
                child: _isConnecting
                    ? const CircularProgressIndicator(color: Colors.black)
                    : const Text(
                        'Connect',
                        style: TextStyle(fontSize: 18),
                      ),
              ),
            ),
            const SizedBox(height: 15),
            TextButton(
              onPressed: _isConnecting
                  ? null
                  : () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ControlScreen(
                            esp32Service: _esp32Service,
                          ),
                        ),
                      );
                    },
              child: const Text(
                'Skip - Continue without connection',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}