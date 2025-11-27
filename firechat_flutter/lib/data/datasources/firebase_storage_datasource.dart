import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

abstract class FirebaseStorageDataSource {
  Future<String> uploadImage(String path, String folder);
  Future<String> uploadVideo(String path, String folder);
  Future<String> uploadDocument(String path, String folder);
  Future<void> deleteFile(String url);
  Future<String> getDownloadUrl(String path);
}

class FirebaseStorageDataSourceImpl implements FirebaseStorageDataSource {
  final FirebaseStorage firebaseStorage;
  final Uuid uuid;

  FirebaseStorageDataSourceImpl({
    required this.firebaseStorage,
    required this.uuid,
  });

  @override
  Future<String> uploadImage(String path, String folder) async {
    final file = File(path);
    final fileName = '${uuid.v4()}.jpg';
    final ref = firebaseStorage.ref().child('$folder/$fileName');
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }

  @override
  Future<String> uploadVideo(String path, String folder) async {
    final file = File(path);
    final fileName = '${uuid.v4()}.mp4';
    final ref = firebaseStorage.ref().child('$folder/$fileName');
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }

  @override
  Future<String> uploadDocument(String path, String folder) async {
    final file = File(path);
    final fileName = path.split('/').last;
    final ref = firebaseStorage.ref().child('$folder/$fileName');
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }

  @override
  Future<void> deleteFile(String url) async {
    final ref = firebaseStorage.refFromURL(url);
    await ref.delete();
  }

  @override
  Future<String> getDownloadUrl(String path) async {
    final ref = firebaseStorage.ref().child(path);
    return await ref.getDownloadURL();
  }
}
