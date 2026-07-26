import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';

@pragma("vm:entry-point")
void overlayMain() {
  runApp(const OverlayApp());
}

class OverlayApp extends StatefulWidget {
  const OverlayApp({super.key});

  @override
  State<OverlayApp> createState() => _OverlayAppState();
}

class _OverlayAppState extends State<OverlayApp> {
  String _speakerName = '';
  bool _isTalking = false;
  bool _isEmergency = false;

  @override
  void initState() {
    super.initState();
    FlutterOverlayWindow.overlayListener.listen((data) {
      if (data != null && data is Map) {
        setState(() {
          _speakerName = data['speakerName'] ?? '';
          _isTalking = data['isTalking'] ?? false;
          _isEmergency = data['isEmergency'] ?? false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.transparent,
        body: GestureDetector(
          onTap: () {
            FlutterOverlayWindow.shareData({'action': 'open_app'});
          },
          child: Container(
            width: 200,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _isEmergency
                  ? Colors.red.shade900.withOpacity(0.95)
                  : const Color(0xFF1A1A1A).withOpacity(0.95),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _isEmergency
                    ? Colors.red
                    : _isTalking
                        ? const Color(0xFF1DB954)
                        : Colors.grey.shade700,
                width: 2,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _isEmergency
                              ? Icons.warning
                              : Icons.settings_input_antenna,
                          color: _isEmergency
                              ? Colors.red
                              : const Color(0xFF1DB954),
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'TelsiApp',
                          style: TextStyle(
                            color: _isEmergency
                                ? Colors.red
                                : const Color(0xFF1DB954),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        FlutterOverlayWindow.closeOverlay();
                      },
                      child: const Icon(
                        Icons.close,
                        color: Colors.grey,
                        size: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_isEmergency)
                  const Text(
                    '🚨 ACİL DURUM!',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  )
                else if (_isTalking && _speakerName.isNotEmpty)
                  Text(
                    '🎙 $_speakerName konuşuyor',
                    style: const TextStyle(
                      color: Color(0xFF1DB954),
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                  )
                else
                  const Text(
                    '📻 Kanal aktif',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                const SizedBox(height: 8),
                // PTT Butonu
                GestureDetector(
                  onTapDown: (_) {
                    FlutterOverlayWindow.shareData({'action': 'start_talking'});
                  },
                  onTapUp: (_) {
                    FlutterOverlayWindow.shareData({'action': 'stop_talking'});
                  },
                  onTapCancel: () {
                    FlutterOverlayWindow.shareData({'action': 'stop_talking'});
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: _isTalking
                          ? const Color(0xFF1DB954)
                          : const Color(0xFF1DB954).withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.mic,
                          color: Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _isTalking ? 'Konuşuyor...' : 'Bas-Konuş',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                // Acil Durum Butonu
                GestureDetector(
                  onTap: () {
                    FlutterOverlayWindow.shareData({'action': 'emergency'});
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red, width: 1),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.warning, color: Colors.red, size: 14),
                        SizedBox(width: 4),
                        Text(
                          'ACİL',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
