import 'package:equatable/equatable.dart';
import 'package:firechat_flutter/data/models/user_model.dart';

class UserEntity extends Equatable {
  final String uid;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final String? phoneNumber;
  final String? bio;
  final bool isOnline;
  final DateTime? lastSeen;
  final List<String> friends;
  final List<String> friendRequests;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserEntity({
    required this.uid,
    this.email,
    this.displayName,
    this.photoUrl,
    this.phoneNumber,
    this.bio,
    this.isOnline = false,
    this.lastSeen,
    this.friends = const [],
    this.friendRequests = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    uid,
    email,
    displayName,
    photoUrl,
    phoneNumber,
    bio,
    isOnline,
    lastSeen,
    friends,
    friendRequests,
    createdAt,
    updatedAt,
  ];

  UserModel toUserModel() {
    return UserModel(
      uid: uid,
      email: email,
      displayName: displayName,
      photoUrl: photoUrl,
      phoneNumber: phoneNumber,
      bio: bio,
      isOnline: isOnline,
      lastSeen: lastSeen,
      friends: friends,
      friendRequests: friendRequests,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
