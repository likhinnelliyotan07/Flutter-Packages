import '../../domain/repositories/storage_repository.dart';
import '../datasources/firebase_storage_datasource.dart';

class StorageRepositoryImpl implements StorageRepository {
  final FirebaseStorageDataSource storageDataSource;

  StorageRepositoryImpl({required this.storageDataSource});

  @override
  Future<String> uploadImage(String path, String folder) {
    return storageDataSource.uploadImage(path, folder);
  }

  @override
  Future<String> uploadVideo(String path, String folder) {
    return storageDataSource.uploadVideo(path, folder);
  }

  @override
  Future<String> uploadDocument(String path, String folder) {
    return storageDataSource.uploadDocument(path, folder);
  }

  @override
  Future<void> deleteFile(String url) {
    return storageDataSource.deleteFile(url);
  }

  @override
  Future<String> getDownloadUrl(String path) {
    return storageDataSource.getDownloadUrl(path);
  }
}
