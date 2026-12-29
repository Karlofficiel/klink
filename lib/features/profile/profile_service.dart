import '../../core/network/api_client.dart';
class ProfileService { ProfileService(this.api); 
final ApiClient api; 
Future<dynamic> getProfile()=>api.get('/profile'); 
Future<dynamic> update(Map<String,dynamic> body)=>api.put('/profile',body:body); }
