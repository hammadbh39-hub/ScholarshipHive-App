import 'dart:async';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vapi/vapi.dart';

class CallingAgentButton extends StatelessWidget {
  const CallingAgentButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: const Icon(Icons.call),
      label: const Text('Talk to AI Assistant'),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const CallingAgentScreen(),
          ),
        );
      },
    );
  }
}

class CallingAgentScreen extends StatefulWidget {
  const CallingAgentScreen({super.key});

  @override
  State<CallingAgentScreen> createState() => _CallingAgentScreenState();
}

class _CallingAgentScreenState extends State<CallingAgentScreen> {
  // Vapi configuration supplied via --dart-define or --dart-define-from-file=.env
  static const String vapiPublicKey =
      String.fromEnvironment('VAPI_PUBLIC_KEY');

  static const String assistantId =
      String.fromEnvironment('VAPI_ASSISTANT_ID');

  VapiClient? _client;

  dynamic _call;
  StreamSubscription<dynamic>? _eventSubscription;

  bool _isConnecting = false;
  bool _isCalling = false;
  bool _isMuted = false;

  String _status = 'Ready to start your call';

  @override
  void initState() {
    super.initState();
    if (vapiPublicKey.isNotEmpty) {
      _client = VapiClient(vapiPublicKey);
    }
  }

  Future<void> _startCall() async {
    if (_isConnecting || _isCalling) return;

    if (_client == null || vapiPublicKey.isEmpty || assistantId.isEmpty) {
      setState(() {
        _status =
            'Vapi configuration missing. Supply VAPI_PUBLIC_KEY and VAPI_ASSISTANT_ID via environment variables.';
      });
      return;
    }

    setState(() {
      _isConnecting = true;
      _status = 'Requesting microphone permission...';
    });

    try {
      final permission = await Permission.microphone.request();

      if (!permission.isGranted) {
        throw Exception(
          'Microphone permission denied. Please allow microphone access.',
        );
      }

      if (!mounted) return;

      setState(() {
        _status = 'Connecting to AI assistant...';
      });

      final call = await _client!.start(
        assistantId: assistantId,
      );

      _call = call;

      await _eventSubscription?.cancel();

      _eventSubscription = call.onEvent.listen(
            (event) {
          if (!mounted) return;

          switch (event.label) {
            case 'call-start':
              setState(() {
                _isConnecting = false;
                _isCalling = true;
                _status = 'Connected — you can speak now';
              });
              break;

            case 'call-end':
              setState(() {
                _isConnecting = false;
                _isCalling = false;
                _isMuted = false;
                _status = 'Call ended';
                _call = null;
              });
              break;

            case 'message':
              debugPrint(
                'Assistant message: ${event.value}',
              );
              break;

            default:
              debugPrint(
                'Vapi event: ${event.label}',
              );
          }
        },
        onError: (Object error) {
          debugPrint('Vapi event error: $error');

          if (!mounted) return;

          setState(() {
            _isConnecting = false;
            _isCalling = false;
            _status = 'Call connection error';
          });
        },
      );

      if (mounted) {
        setState(() {
          _isConnecting = false;
          _isCalling = true;
          _status = 'Call started — speak to your assistant';
        });
      }
    } catch (error) {
      debugPrint('Failed to start call: $error');

      if (!mounted) return;

      setState(() {
        _isConnecting = false;
        _isCalling = false;
        _status = 'Could not start call: $error';
      });
    }
  }

  Future<void> _toggleMute() async {
    if (_call == null || !_isCalling) return;

    try {
      final nextMutedState = !_isMuted;

      _call.setMuted(nextMutedState);

      if (!mounted) return;

      setState(() {
        _isMuted = nextMutedState;
        _status = _isMuted ? 'Microphone muted' : 'You can speak now';
      });
    } catch (error) {
      debugPrint('Mute error: $error');
    }
  }

  Future<void> _endCall() async {
    final call = _call;

    if (call == null) {
      if (!mounted) return;

      setState(() {
        _isConnecting = false;
        _isCalling = false;
        _status = 'Ready to start your call';
      });
      return;
    }

    setState(() {
      _status = 'Ending call...';
    });

    try {
      await call.stop();
    } catch (error) {
      debugPrint('Error ending call: $error');
    } finally {
      try {
        call.dispose();
      } catch (error) {
        debugPrint('Call cleanup error: $error');
      }

      await _eventSubscription?.cancel();
      _eventSubscription = null;
      _call = null;

      if (mounted) {
        setState(() {
          _isConnecting = false;
          _isCalling = false;
          _isMuted = false;
          _status = 'Call ended';
        });
      }
    }
  }

  @override
  void dispose() {
    _eventSubscription?.cancel();

    try {
      _call?.dispose();
    } catch (error) {
      debugPrint('Call cleanup error: $error');
    }

    _client?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isActive = _isCalling || _isConnecting;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Calling Assistant'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: isActive
                        ? Colors.green.withOpacity(0.12)
                        : Colors.blue.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isCalling
                        ? Icons.graphic_eq
                        : _isConnecting
                        ? Icons.sync
                        : Icons.support_agent,
                    size: 76,
                    color: _isCalling ? Colors.green : Colors.blue,
                  ),
                ),

                const SizedBox(height: 28),

                const Text(
                  'AI Voice Assistant',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  _status,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 36),

                if (!isActive)
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: _startCall,
                      icon: const Icon(Icons.call),
                      label: const Text(
                        'Start Call',
                        style: TextStyle(fontSize: 17),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),

                if (_isConnecting)
                  const CircularProgressIndicator(),

                if (_isCalling) ...[
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: _toggleMute,
                      icon: Icon(
                        _isMuted ? Icons.mic_off : Icons.mic,
                      ),
                      label: Text(
                        _isMuted ? 'Unmute Microphone' : 'Mute Microphone',
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: _endCall,
                      icon: const Icon(Icons.call_end),
                      label: const Text('End Call'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}