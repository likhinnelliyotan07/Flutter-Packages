abstract class StorageRepository {
  Future<String> uploadImage(String path, String folder);
  Future<String> uploadVideo(String path, String folder);
  Future<String> uploadDocument(String path, String folder);
  Future<void> deleteFile(String url);
  Future<String> getDownloadUrl(String path);
}
