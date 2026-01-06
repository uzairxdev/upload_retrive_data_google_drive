import 'dart:io';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:google_sign_in/google_sign_in.dart';
import '../../core/utils/google_auth_client.dart';
import '../models/drive_file.dart';

class GoogleDriveRepository {
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: [drive.DriveApi.driveFileScope]);
  drive.DriveApi? _driveApi;

  Future<bool> signIn() async {
    try {
      final account = await _googleSignIn.signIn();
      if (account == null) return false;

      final authHeaders = await account.authHeaders;
      final client = GoogleAuthClient(authHeaders);
      _driveApi = drive.DriveApi(client);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    _driveApi = null;
  }

  Future<String?> uploadImage(File imageFile, String fileName) async {
    if (_driveApi == null) return null;

    try {
      final driveFile = drive.File()
        ..name = fileName
        ..mimeType = 'image/jpeg';

      final response = await _driveApi!.files.create(
        driveFile,
        uploadMedia: drive.Media(imageFile.openRead(), imageFile.lengthSync()),
      );

      return response.id;
    } catch (e) {
      return null;
    }
  }

  Future<List<DriveFile>> listImages() async {
    if (_driveApi == null) return [];

    try {
      final fileList = await _driveApi!.files.list(
        q: "mimeType contains 'image/'",
        spaces: 'drive',
        $fields: 'files(id, name, mimeType, createdTime, thumbnailLink)',
      );

      return (fileList.files ?? []).map((file) => DriveFile(
        id: file.id!,
        name: file.name ?? 'Unknown',
        thumbnailLink: file.thumbnailLink,
        createdTime: file.createdTime,
      )).toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> deleteImage(String fileId) async {
    if (_driveApi == null) return false;

    try {
      await _driveApi!.files.delete(fileId);
      return true;
    } catch (e) {
      return false;
    }
  }
}
