import 'dart:io';
import 'package:flutter/material.dart';
import '../../data/models/drive_file.dart';
import '../../data/repositories/google_drive_repository.dart';

class DriveProvider extends ChangeNotifier {
  final GoogleDriveRepository _repository;

  DriveProvider(this._repository);

  List<DriveFile> _images = [];
  bool _isSignedIn = false;
  bool _isLoading = false;

  List<DriveFile> get images => _images;
  bool get isSignedIn => _isSignedIn;
  bool get isLoading => _isLoading;

  Future<bool> signIn() async {
    _isLoading = true;
    notifyListeners();

    final success = await _repository.signIn();
    if (success) {
      _isSignedIn = true;
      await loadImages();
    }

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<void> signOut() async {
    await _repository.signOut();
    _isSignedIn = false;
    _images = [];
    notifyListeners();
  }

  Future<void> loadImages() async {
    _isLoading = true;
    notifyListeners();

    _images = await _repository.listImages();

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> uploadImage(File imageFile, String fileName) async {
    _isLoading = true;
    notifyListeners();

    final fileId = await _repository.uploadImage(imageFile, fileName);
    final success = fileId != null;

    if (success) {
      await loadImages();
    }

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<bool> deleteImage(String fileId) async {
    _isLoading = true;
    notifyListeners();

    final success = await _repository.deleteImage(fileId);

    if (success) {
      await loadImages();
    }

    _isLoading = false;
    notifyListeners();
    return success;
  }
}
