import '../../core/network/api_client.dart';
class SettingsService { SettingsService(this.api); 
final ApiClient api; 
Future<dynamic> blocked()=>api.get('/blocked-contacts');
 Future<dynamic> security()=>api.get('/security'); }
