import '../../core/network/api_client.dart';

class DiscussionsService {
  DiscussionsService(this.api);
  final ApiClient api;

  Future<dynamic> list() => api.get('/conversations');
  Future<dynamic> archive(String id) =>
      api.post('/conversations/$id/archive');
  Future<dynamic> pin(String id) => api.post('/conversations/$id/pin');
  Future<dynamic> markUnread(String id) =>
      api.post('/conversations/$id/unread');
  Future<dynamic> block(String id) => api.post('/conversations/$id/block');
  Future<dynamic> unblock(String id) =>
      api.post('/conversations/$id/unblock');
  Future<void> delete(String id) => api.delete('/conversations/$id');
}
