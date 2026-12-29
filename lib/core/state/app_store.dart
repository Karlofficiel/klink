import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import '../storage/preferences.dart';

class Conversation {
  Conversation({
    required this.id,
    required this.name,
    required this.message,
    required this.time,
    this.unread = 0,
    this.group = false,
    this.archived = false,
    this.blocked = false,
    this.pinned = false,
  });

  final String id;
  final String name;
  final String message;
  final String time;
  int unread;
  final bool group;
  bool archived;
  bool blocked;
  bool pinned;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'message': message,
        'time': time,
        'unread': unread,
        'group': group,
        'archived': archived,
        'blocked': blocked,
        'pinned': pinned,
      };

  factory Conversation.fromJson(Map<String, dynamic> json) => Conversation(
        id: '${json['id'] ?? ''}',
        name: '${json['name'] ?? ''}',
        message: '${json['message'] ?? ''}',
        time: '${json['time'] ?? ''}',
        unread: (json['unread'] as num?)?.toInt() ?? 0,
        group: json['group'] == true,
        archived: json['archived'] == true,
        blocked: json['blocked'] == true,
        pinned: json['pinned'] == true,
      );
}

class ReminderItem {
  ReminderItem({
    required this.id,
    required this.title,
    required this.person,
    required this.dateTime,
    this.note = '',
    this.notify = true,
  });

  final String id;
  final String title;
  final String person;
  final DateTime dateTime;
  final String note;
  final bool notify;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'person': person,
        'dateTime': dateTime.toIso8601String(),
        'note': note,
        'notify': notify,
      };

  factory ReminderItem.fromJson(Map<String, dynamic> json) => ReminderItem(
        id: '${json['id'] ?? ''}',
        title: '${json['title'] ?? ''}',
        person: '${json['person'] ?? ''}',
        dateTime:
            DateTime.tryParse('${json['dateTime'] ?? ''}') ?? DateTime.now(),
        note: '${json['note'] ?? ''}',
        notify: json['notify'] != false,
      );
}

class ProfileData {
  String name = 'Chloé Martin';
  String phone = '+33 6 12 34 56 78';
  String email = 'chloe.martin@gmail.com';
  String bio =
      'Toujours partante pour de nouveaux trajets et de belles rencontres ! 🚙';
  Uint8List? photo;
}

enum StatusKind { image, text }

class StatusItem {
  StatusItem({
    required this.id,
    required this.createdAt,
    required this.expiresAt,
    required this.kind,
    this.image,
    this.text,
    this.backgroundIndex = 0,
  });

  final String id;
  final DateTime createdAt;
  final DateTime expiresAt;
  final StatusKind kind;
  final Uint8List? image;
  final String? text;
  final int backgroundIndex;

  bool get expired => DateTime.now().isAfter(expiresAt);

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'createdAt': createdAt.toIso8601String(),
        'expiresAt': expiresAt.toIso8601String(),
        'kind': kind.name,
        'image': image == null ? null : base64Encode(image!),
        'text': text,
        'backgroundIndex': backgroundIndex,
      };

  factory StatusItem.fromJson(Map<String, dynamic> json) {
    final String? encoded = json['image'] as String?;
    return StatusItem(
      id: '${json['id'] ?? ''}',
      createdAt: DateTime.tryParse('${json['createdAt'] ?? ''}') ?? DateTime.now(),
      expiresAt: DateTime.tryParse('${json['expiresAt'] ?? ''}') ??
          DateTime.now().add(const Duration(hours: 24)),
      kind: json['kind'] == 'text' ? StatusKind.text : StatusKind.image,
      image: encoded == null || encoded.isEmpty ? null : base64Decode(encoded),
      text: json['text'] as String?,
      backgroundIndex: (json['backgroundIndex'] as num?)?.toInt() ?? 0,
    );
  }
}

class AppStore extends ChangeNotifier {
  final Preferences _prefs = Preferences();
  final ProfileData profile = ProfileData();
  Timer? _statusExpiryTimer;

  final List<Conversation> conversations = <Conversation>[];
  final List<ReminderItem> reminders = <ReminderItem>[];
  final Set<String> blockedContacts = <String>{};
  final Set<String> statusHiddenFrom = <String>{};
  final List<StatusItem> statuses = <StatusItem>[];

  List<Conversation> get active {
    final List<Conversation> values =
        conversations.where((Conversation c) => !c.archived).toList();
    values.sort((Conversation a, Conversation b) {
      if (a.pinned == b.pinned) return 0;
      return a.pinned ? -1 : 1;
    });
    return values;
  }

  List<Conversation> get archived =>
      conversations.where((Conversation c) => c.archived).toList();

  List<StatusItem> get activeStatuses {
    _removeExpiredStatuses(notify: false);
    return List<StatusItem>.unmodifiable(statuses);
  }

  Future<void> loadLocal() async {
    final Map<String, dynamic>? state = await _prefs.getState();
    conversations.clear();
    reminders.clear();
    blockedContacts.clear();
    statusHiddenFrom.clear();
    statuses.clear();

    if (state == null) {
      conversations.addAll(_seedConversations());
      reminders.addAll(_seedReminders());
      await _persist();
      _scheduleStatusExpiry();
      return;
    }

    final dynamic rawConversations = state['conversations'];
    if (rawConversations is List) {
      for (final dynamic item in rawConversations) {
        if (item is Map) {
          conversations.add(
            Conversation.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    if (conversations.isEmpty) conversations.addAll(_seedConversations());

    final dynamic rawReminders = state['reminders'];
    if (rawReminders is List) {
      for (final dynamic item in rawReminders) {
        if (item is Map) {
          reminders.add(
            ReminderItem.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }

    final dynamic rawBlocked = state['blockedContacts'];
    if (rawBlocked is List) {
      blockedContacts.addAll(rawBlocked.map((dynamic e) => '$e'));
    }

    final dynamic rawHidden = state['statusHiddenFrom'];
    if (rawHidden is List) {
      statusHiddenFrom.addAll(rawHidden.map((dynamic e) => '$e'));
    }

    final dynamic rawProfile = state['profile'];
    if (rawProfile is Map) {
      profile.name = '${rawProfile['name'] ?? profile.name}';
      profile.phone = '${rawProfile['phone'] ?? profile.phone}';
      profile.email = '${rawProfile['email'] ?? profile.email}';
      profile.bio = '${rawProfile['bio'] ?? profile.bio}';
    }

    final dynamic rawStatuses = state['statuses'];
    if (rawStatuses is List) {
      for (final dynamic item in rawStatuses) {
        if (item is Map) {
          final StatusItem status =
              StatusItem.fromJson(Map<String, dynamic>.from(item));
          if (!status.expired) statuses.add(status);
        }
      }
    }

    _scheduleStatusExpiry();
  }

  Future<void> _persist() async {
    await _prefs.setState(<String, dynamic>{
      'conversations':
          conversations.map((Conversation e) => e.toJson()).toList(),
      'reminders': reminders.map((ReminderItem e) => e.toJson()).toList(),
      'blockedContacts': blockedContacts.toList(),
      'statusHiddenFrom': statusHiddenFrom.toList(),
      'statuses': statuses.map((StatusItem e) => e.toJson()).toList(),
      'profile': <String, dynamic>{
        'name': profile.name,
        'phone': profile.phone,
        'email': profile.email,
        'bio': profile.bio,
      },
    });
  }

  void archive(String id) {
    conversations.firstWhere((Conversation c) => c.id == id).archived = true;
    notifyListeners();
    unawaited(_persist());
  }

  void unarchive(String id) {
    conversations.firstWhere((Conversation c) => c.id == id).archived = false;
    notifyListeners();
    unawaited(_persist());
  }

  void toggleBlockConversation(String id) {
    final Conversation c =
        conversations.firstWhere((Conversation e) => e.id == id);
    c.blocked = !c.blocked;
    if (c.blocked) {
      blockedContacts.add(c.name);
    } else {
      blockedContacts.remove(c.name);
    }
    notifyListeners();
    unawaited(_persist());
  }

  void togglePinConversation(String id) {
    final Conversation c =
        conversations.firstWhere((Conversation e) => e.id == id);
    c.pinned = !c.pinned;
    notifyListeners();
    unawaited(_persist());
  }

  void markConversationUnread(String id) {
    final Conversation c =
        conversations.firstWhere((Conversation e) => e.id == id);
    if (c.unread == 0) c.unread = 1;
    notifyListeners();
    unawaited(_persist());
  }

  void deleteConversation(String id) {
    conversations.removeWhere((Conversation c) => c.id == id);
    notifyListeners();
    unawaited(_persist());
  }

  void toggleBlocked(String name) {
    if (!blockedContacts.add(name)) blockedContacts.remove(name);
    notifyListeners();
    unawaited(_persist());
  }

  void toggleStatusHidden(String name) {
    if (!statusHiddenFrom.add(name)) statusHiddenFrom.remove(name);
    notifyListeners();
    unawaited(_persist());
  }

  void addReminder(ReminderItem item) {
    reminders.add(item);
    notifyListeners();
    unawaited(_persist());
  }

  void updateProfile(String name, String phone, String email) {
    profile.name = name;
    profile.phone = phone;
    profile.email = email;
    notifyListeners();
    unawaited(_persist());
  }

  void updateBio(String value) {
    profile.bio = value;
    notifyListeners();
    unawaited(_persist());
  }

  void setPhoto(Uint8List bytes) {
    profile.photo = bytes;
    notifyListeners();
  }

  void addImageStatus(Uint8List bytes) {
    final DateTime now = DateTime.now();
    statuses.insert(
      0,
      StatusItem(
        id: now.microsecondsSinceEpoch.toString(),
        createdAt: now,
        expiresAt: now.add(const Duration(hours: 24)),
        kind: StatusKind.image,
        image: bytes,
      ),
    );
    notifyListeners();
    unawaited(_persist());
    _scheduleStatusExpiry();
  }

  void addTextStatus(String text, {int backgroundIndex = 0}) {
    final String value = text.trim();
    if (value.isEmpty) return;
    final DateTime now = DateTime.now();
    statuses.insert(
      0,
      StatusItem(
        id: now.microsecondsSinceEpoch.toString(),
        createdAt: now,
        expiresAt: now.add(const Duration(hours: 24)),
        kind: StatusKind.text,
        text: value,
        backgroundIndex: backgroundIndex,
      ),
    );
    notifyListeners();
    unawaited(_persist());
    _scheduleStatusExpiry();
  }

  void deleteStatus(String id) {
    statuses.removeWhere((StatusItem s) => s.id == id);
    notifyListeners();
    unawaited(_persist());
    _scheduleStatusExpiry();
  }

  void _removeExpiredStatuses({bool notify = true}) {
    final int before = statuses.length;
    statuses.removeWhere((StatusItem s) => s.expired);
    if (statuses.length != before) {
      if (notify) notifyListeners();
      unawaited(_persist());
    }
  }

  void _scheduleStatusExpiry() {
    _statusExpiryTimer?.cancel();
    _removeExpiredStatuses(notify: false);
    if (statuses.isEmpty) return;

    DateTime nextExpiry = statuses.first.expiresAt;
    for (final StatusItem status in statuses.skip(1)) {
      if (status.expiresAt.isBefore(nextExpiry)) {
        nextExpiry = status.expiresAt;
      }
    }

    Duration delay = nextExpiry.difference(DateTime.now());
    if (delay.isNegative) delay = Duration.zero;
    _statusExpiryTimer = Timer(delay + const Duration(milliseconds: 250), () {
      _removeExpiredStatuses();
      _scheduleStatusExpiry();
    });
  }

  @override
  void dispose() {
    _statusExpiryTimer?.cancel();
    super.dispose();
  }

  List<Conversation> _seedConversations() => <Conversation>[
        Conversation(
          id: '1',
          name: 'Sophie Martin',
          message: 'Ça marche ! On se retrouve à 8h 🚗',
          time: '17:24',
          unread: 3,
          pinned: true,
        ),
        Conversation(
          id: '2',
          name: 'Lucas Bernard',
          message: 'Parfait, à demain ! 👍',
          time: '16:51',
          unread: 1,
        ),
        Conversation(
          id: '3',
          name: 'Équipe Marketing',
          message: 'Marie : Super idée !',
          time: '14:32',
          group: true,
        ),
        Conversation(
          id: '4',
          name: 'Emma Dubois',
          message: 'On reste en contact.',
          time: '12:18',
        ),
      ];

  List<ReminderItem> _seedReminders() => <ReminderItem>[
        ReminderItem(
          id: 'r1',
          title: 'Relancer pour le projet',
          person: 'Sophie Martin',
          dateTime: DateTime.now(),
          note: 'On reste en contact.',
        ),
      ];
}
