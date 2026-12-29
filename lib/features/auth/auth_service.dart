import '../../core/network/api_client.dart';
class AuthService { AuthService(this.api); 
final ApiClient api; Future<dynamic> login(Map<String,dynamic> body)=>api.post('/auth/login',body:body);
 Future<dynamic> register(Map<String,dynamic> body)=>api.post('/auth/register',body:body); 
 Future<dynamic> refresh(Map<String,dynamic> body)=>api.post('/auth/refresh',body:body); }
