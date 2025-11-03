import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ar_flutter_plugin/datatypes/hittest_result_types.dart';
import 'package:ar_flutter_plugin/models/ar_hittest_result.dart';
import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
import 'package:ar_flutter_plugin/datatypes/config_planedetection.dart';
import 'package:ar_flutter_plugin/managers/ar_location_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin/datatypes/node_types.dart';
import 'package:ar_flutter_plugin/models/ar_node.dart';
import 'package:provider/provider.dart';
import 'package:vector_math/vector_math_64.dart' as vector;
import '../models/dish.dart';
import '../providers/ar_provider.dart';
import '../widgets/ar_controls.dart';

/// AR view screen for visualizing 3D dish models
class ARViewScreen extends StatefulWidget {
  final Dish dish;

  const ARViewScreen({super.key, required this.dish});

  @override
  State<ARViewScreen> createState() => _ARViewScreenState();
}

class _ARViewScreenState extends State<ARViewScreen> {
  ARSessionManager? arSessionManager;
  ARObjectManager? arObjectManager;
  ARAnchorManager? arAnchorManager;
  ARNode? currentNode;
  bool isModelPlaced = false;

  // Debouncing variables for scale changes
  Timer? _scaleDebounceTimer;
  double _pendingScale = 1.0;
  bool _isUpdatingNode = false;

  @override
  void dispose() {
    _scaleDebounceTimer?.cancel();
    arSessionManager?.dispose();
    super.dispose();
  }

  void onARViewCreated(
    ARSessionManager arSessionManager,
    ARObjectManager arObjectManager,
    ARAnchorManager arAnchorManager,
    ARLocationManager arLocationManager,
  ) {
    debugPrint('🎯 AR View Created - Initializing AR Session...');

    this.arSessionManager = arSessionManager;
    this.arObjectManager = arObjectManager;
    this.arAnchorManager = arAnchorManager;

    this.arSessionManager!.onInitialize(
      showFeaturePoints: false,
      showPlanes: true,
      showWorldOrigin: false,
      handlePans: true,
      handleRotation: true,
    );

    debugPrint('✅ AR Session initialized');

    this.arObjectManager!.onInitialize();

    debugPrint('✅ AR Object Manager initialized');

    // Listen to tap events to place the model
    this.arSessionManager!.onPlaneOrPointTap = onPlaneOrPointTapped;

    debugPrint('✅ AR View fully configured and ready');
  }

  Future<void> onPlaneOrPointTapped(
    List<ARHitTestResult> hitTestResults,
  ) async {
    if (hitTestResults.isEmpty) return;

    final singleHitTestResult = hitTestResults.firstWhere(
      (hitTestResult) => hitTestResult.type == ARHitTestResultType.plane,
      orElse: () => hitTestResults.first,
    );

    // If model already placed, remove it
    if (currentNode != null) {
      await arObjectManager!.removeNode(currentNode!);
      currentNode = null;
    }

    // Create new AR node with the dish model
    final newNode = ARNode(
      type: NodeType.localGLTF2,
      uri: widget.dish.modelPath,
      scale: vector.Vector3(0.2, 0.2, 0.2),
      position: vector.Vector3(
        singleHitTestResult.worldTransform.getColumn(3).x,
        singleHitTestResult.worldTransform.getColumn(3).y,
        singleHitTestResult.worldTransform.getColumn(3).z,
      ),
      rotation: vector.Vector4(1.0, 0.0, 0.0, 0.0),
    );

    final didAddNode = await arObjectManager!.addNode(newNode);
    if (didAddNode!) {
      currentNode = newNode;
      setState(() {
        isModelPlaced = true;
      });

      final arProvider = Provider.of<ARProvider>(context, listen: false);
      arProvider.setModelPlaced(true);

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${widget.dish.name} placed in AR!'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> onScaleChanged(double scale) async {
    _pendingScale = scale;

    // Cancel any existing timer
    _scaleDebounceTimer?.cancel();

    // Set a timer to apply the scale after user stops adjusting (debounce)
    _scaleDebounceTimer = Timer(const Duration(milliseconds: 150), () {
      _applyScale(_pendingScale);
    });
  }

  Future<void> _applyScale(double scale) async {
    if (currentNode != null && arObjectManager != null && !_isUpdatingNode) {
      _isUpdatingNode = true;

      try {
        // Remove old node and create new one with updated scale
        final oldPosition = currentNode!.position;

        await arObjectManager!.removeNode(currentNode!);

        final newNode = ARNode(
          type: NodeType.localGLTF2,
          uri: widget.dish.modelPath,
          scale: vector.Vector3(scale * 0.2, scale * 0.2, scale * 0.2),
          position: oldPosition,
          rotation: vector.Vector4(1.0, 0.0, 0.0, 0.0),
        );

        final didAddNode = await arObjectManager!.addNode(newNode);
        if (didAddNode!) {
          currentNode = newNode;
        }
      } catch (e) {
        debugPrint('Error updating node scale: $e');
      } finally {
        _isUpdatingNode = false;
      }
    }
  }

  Future<void> onRotatePressed() async {
    if (currentNode != null && arObjectManager != null && !_isUpdatingNode) {
      _isUpdatingNode = true;

      try {
        // Remove old node and create new one with updated rotation
        final oldPosition = currentNode!.position;
        final oldScale = currentNode!.scale;

        await arObjectManager!.removeNode(currentNode!);

        // Rotate around Y axis by creating new node
        final newNode = ARNode(
          type: NodeType.localGLTF2,
          uri: widget.dish.modelPath,
          scale: oldScale,
          position: oldPosition,
          rotation: vector.Vector4(0.0, 1.0, 0.0, 0.5), // Rotate on Y axis
        );

        final didAddNode = await arObjectManager!.addNode(newNode);
        if (didAddNode!) {
          currentNode = newNode;
        }
      } catch (e) {
        debugPrint('Error rotating node: $e');
      } finally {
        _isUpdatingNode = false;
      }
    }
  }

  Future<void> onResetPressed() async {
    if (currentNode != null) {
      await arObjectManager!.removeNode(currentNode!);
      currentNode = null;
      setState(() {
        isModelPlaced = false;
      });

      final arProvider = Provider.of<ARProvider>(context, listen: false);
      arProvider.resetModel();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Model removed. Tap to place again.'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.dish.name),
        backgroundColor: Colors.deepOrange,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showDishInfo(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          ARView(
            onARViewCreated: onARViewCreated,
            planeDetectionConfig: PlaneDetectionConfig.horizontalAndVertical,
          ),

          // Instructions overlay
          if (!isModelPlaced)
            Positioned(
              top: 120,
              left: 0,
              right: 0,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.touch_app, color: Colors.white, size: 32),
                    SizedBox(height: 8),
                    Text(
                      'Tap on a surface to place the dish',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

          // AR Controls
          if (isModelPlaced)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: ARControls(
                onScaleChanged: onScaleChanged,
                onRotatePressed: onRotatePressed,
                onResetPressed: onResetPressed,
              ),
            ),
        ],
      ),
    );
  }

  void _showDishInfo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.dish.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              widget.dish.description,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(
              '\$${widget.dish.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Ingredients:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.dish.ingredients.map((ingredient) {
                return Chip(
                  label: Text(ingredient),
                  backgroundColor: Colors.orange.shade100,
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
