import 'package:ibadah_quest/data/models/user_entity.dart';

class FamilyService {
  String? _parentPin; // In-memory for session, normally persisted securely

  UserEntity addChild(String name, String avatarId, String groupId) {
    return UserEntity()
      ..name = name
      ..avatarId = avatarId
      ..groupId = groupId
      ..role = UserRole.member;
  }

  void setParentPin(String pin) {
    _parentPin = pin;
  }

  bool verifyParentPin(String inputPin) {
    return _parentPin == inputPin;
  }
}
