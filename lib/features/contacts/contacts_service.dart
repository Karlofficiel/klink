import '../../core/network/api_client.dart';
class ContactsService { ContactsService(this.api); 
final ApiClient api; 
Future<dynamic> list()=>api.get('/contacts'); 
Future<dynamic> create(Map<String,dynamic> body)=>api.post('/contacts',body:body); 
Future<dynamic> createGroup(Map<String,dynamic> body)=>api.post('/groups',body:body); }
