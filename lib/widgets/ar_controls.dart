import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ar_provider.dart';

/// AR control buttons for manipulating the 3D model
class ARControls extends StatefulWidget {
  final Function(double) onScaleChanged;
  final VoidCallback onRotatePressed;
  final VoidCallback onResetPressed;

  const ARControls({
    super.key,
    required this.onScaleChanged,
    required this.onRotatePressed,
    required this.onResetPressed,
  });

  @override
  State<ARControls> createState() => _ARControlsState();
}

class _ARControlsState extends State<ARControls> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ARProvider>(
      builder: (context, arProvider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.7),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Scale control
                Row(
                  children: [
                    const Icon(Icons.zoom_out, color: Colors.white),
                    Expanded(
                      child: Slider(
                        value: arProvider.modelScale,
                        min: 0.5,
                        max: 3.0,
                        activeColor: Colors.deepOrange,
                        inactiveColor: Colors.white.withOpacity(0.3),
                        onChanged: (value) {
                          arProvider.updateScale(value);
                          widget.onScaleChanged(value);
                        },
                      ),
                    ),
                    const Icon(Icons.zoom_in, color: Colors.white),
                  ],
                ),

                const SizedBox(height: 8),

                // Action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Rotate button
                    _buildControlButton(
                      icon: Icons.rotate_right,
                      label: 'Rotate',
                      onPressed: widget.onRotatePressed,
                    ),

                    // Reset button
                    _buildControlButton(
                      icon: Icons.refresh,
                      label: 'Reset',
                      onPressed: widget.onResetPressed,
                      color: Colors.red,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    Color? color,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? Colors.deepOrange,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}
