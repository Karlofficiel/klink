import 'package:flutter/material.dart';
import '../../contacts/screens/contacts_screen.dart';
import '../../discussions/screens/discussions_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../reminders/screens/reminders_screen.dart';
import '../../status/screens/status_screen.dart';

class MainShell extends StatefulWidget { const MainShell({super.key}); @override State<MainShell> createState()=>_MainShellState(); }
class _MainShellState extends State<MainShell> {
  int index=0;
  final List<Widget> pages=const <Widget>[DiscussionsScreen(),StatusScreen(),RemindersScreen(),ContactsScreen(),ProfileScreen()];
  @override Widget build(BuildContext context)=>Scaffold(body:IndexedStack(index:index,children:pages),bottomNavigationBar:NavigationBar(selectedIndex:index,onDestinationSelected:(int v)=>setState(()=>index=v),destinations:const <NavigationDestination>[
    NavigationDestination(icon:Icon(Icons.forum_outlined),selectedIcon:Icon(Icons.forum_rounded),label:'Discussions'),
    NavigationDestination(icon:Icon(Icons.auto_awesome_motion_outlined),selectedIcon:Icon(Icons.auto_awesome_motion_rounded),label:'Statuts'),
    NavigationDestination(icon:Icon(Icons.notifications_none_rounded),selectedIcon:Icon(Icons.notifications_rounded),label:'Rappels'),
    NavigationDestination(icon:Icon(Icons.people_alt_outlined),selectedIcon:Icon(Icons.people_alt_rounded),label:'Contacts'),
    NavigationDestination(icon:Icon(Icons.account_circle_outlined),selectedIcon:Icon(Icons.account_circle_rounded),label:'Profil'),
  ]));
}
