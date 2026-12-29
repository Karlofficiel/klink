import '../../core/network/api_client.dart';

class StatusService {
  StatusService(this.api);
  final ApiClient api;

  Future<dynamic> list() => api.get('/statuses');
  Future<dynamic> createImage(Map<String, dynamic> body) =>
      api.post('/statuses/image', body: body);
  Future<dynamic> createText(Map<String, dynamic> body) =>
      api.post('/statuses/text', body: body);
  Future<void> delete(String id) => api.delete('/statuses/$id');
  Future<dynamic> updatePrivacy(Map<String, dynamic> body) =>
      api.put('/status-privacy', body: body);
}
