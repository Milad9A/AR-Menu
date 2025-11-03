import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart' as vector;

/// Provider for managing AR state and interactions
class ARProvider extends ChangeNotifier {
  bool _isARActive = false;
  bool _isModelPlaced = false;
  double _modelScale = 1.0;
  vector.Vector3 _modelPosition = vector.Vector3(0, 0, -1);
  vector.Vector3 _modelRotation = vector.Vector3(0, 0, 0);

  bool get isARActive => _isARActive;
  bool get isModelPlaced => _isModelPlaced;
  double get modelScale => _modelScale;
  vector.Vector3 get modelPosition => _modelPosition;
  vector.Vector3 get modelRotation => _modelRotation;

  void setARActive(bool active) {
    _isARActive = active;
    notifyListeners();
  }

  void setModelPlaced(bool placed) {
    _isModelPlaced = placed;
    notifyListeners();
  }

  void updateScale(double scale) {
    _modelScale = scale.clamp(0.5, 3.0);
    notifyListeners();
  }

  void increaseScale() {
    _modelScale = (_modelScale + 0.1).clamp(0.5, 3.0);
    notifyListeners();
  }

  void decreaseScale() {
    _modelScale = (_modelScale - 0.1).clamp(0.5, 3.0);
    notifyListeners();
  }

  void updatePosition(vector.Vector3 position) {
    _modelPosition = position;
    notifyListeners();
  }

  void updateRotation(vector.Vector3 rotation) {
    _modelRotation = rotation;
    notifyListeners();
  }

  void rotateY(double angle) {
    _modelRotation.y += angle;
    notifyListeners();
  }

  void resetModel() {
    _isModelPlaced = false;
    _modelScale = 1.0;
    _modelPosition = vector.Vector3(0, 0, -1);
    _modelRotation = vector.Vector3(0, 0, 0);
    notifyListeners();
  }

  void resetAll() {
    _isARActive = false;
    resetModel();
  }
}
