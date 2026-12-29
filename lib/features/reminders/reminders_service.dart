import '../../core/network/api_client.dart';
class RemindersService { RemindersService(this.api);
 final ApiClient api; 
 Future<dynamic> list()=>api.get('/reminders'); 
 Future<dynamic> create(Map<String,dynamic> body)=>api.post('/reminders',body:body); }
