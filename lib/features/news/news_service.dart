import '../../core/network/api_client.dart';
class NewsService { NewsService(this.api); 
final ApiClient api; 
Future<dynamic> list()=>api.get('/news'); }
