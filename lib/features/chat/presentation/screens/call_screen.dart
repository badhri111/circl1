import 'package:flutter/material.dart';
import 'package:myapp/core/app_theme.dart';

class CallScreen extends StatefulWidget {
  final String conversationId;
  final bool isVideo;
  const CallScreen({super.key, required this.conversationId, this.isVideo = false});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  bool _isMuted = false;
  bool _isSpeakerOn = true;
  bool _isVideoOff = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          if (widget.isVideo) _buildVideoLayout() else _buildAudioLayout(),
          _buildControls(),
          Positioned(
            top: 48,
            left: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Username',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 8),
                const Text(
                  '00:45',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioLayout() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 150,
            height: 150,
            decoration: const BoxDecoration(
              color: AppTheme.primaryBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, size: 100, color: Colors.white),
          ),
          const SizedBox(height: 48),
          const Text(
            'Calling...',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoLayout() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.grey.shade900,
      child: Stack(
        children: [
          // Remote Video Placeholder
          const Center(child: Icon(Icons.videocam_off, color: Colors.white24, size: 80)),
          // Local Video PiP
          Positioned(
            top: 48,
            right: 24,
            child: Container(
              width: 120,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white24),
              ),
              child: const Icon(Icons.person, color: Colors.white24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Positioned(
      bottom: 48,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildCallAction(
            icon: _isMuted ? Icons.mic_off : Icons.mic,
            label: 'Mute',
            onTap: () => setState(() => _isMuted = !_isMuted),
            active: _isMuted,
          ),
          if (widget.isVideo)
            _buildCallAction(
              icon: _isVideoOff ? Icons.videocam_off : Icons.videocam,
              label: 'Video',
              onTap: () => setState(() => _isVideoOff = !_isVideoOff),
              active: _isVideoOff,
            )
          else
            _buildCallAction(
              icon: _isSpeakerOn ? Icons.volume_up : Icons.volume_off,
              label: 'Speaker',
              onTap: () => setState(() => _isSpeakerOn = !_isSpeakerOn),
              active: _isSpeakerOn,
            ),
          FloatingActionButton(
            heroTag: 'end_call',
            onPressed: () => Navigator.pop(context),
            backgroundColor: Colors.red,
            child: const Icon(Icons.call_end),
          ),
        ],
      ),
    );
  }

  Widget _buildCallAction({required IconData icon, required String label, required VoidCallback onTap, bool active = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: onTap,
          icon: Icon(icon, color: Colors.white),
          style: IconButton.styleFrom(
            backgroundColor: active ? Colors.white24 : Colors.transparent,
            padding: const EdgeInsets.all(12),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}
