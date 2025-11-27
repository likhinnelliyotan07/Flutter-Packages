import 'package:equatable/equatable.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

class SearchUsers extends UserEvent {
  final String query;

  const SearchUsers({required this.query});

  @override
  List<Object?> get props => [query];
}

class LoadFriends extends UserEvent {
  final String userId;

  const LoadFriends({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class SendFriendRequest extends UserEvent {
  final String fromUid;
  final String toUid;

  const SendFriendRequest({required this.fromUid, required this.toUid});

  @override
  List<Object?> get props => [fromUid, toUid];
}

class AcceptFriendRequest extends UserEvent {
  final String uid;
  final String friendUid;

  const AcceptFriendRequest({required this.uid, required this.friendUid});

  @override
  List<Object?> get props => [uid, friendUid];
}

class RejectFriendRequest extends UserEvent {
  final String uid;
  final String friendUid;

  const RejectFriendRequest({required this.uid, required this.friendUid});

  @override
  List<Object?> get props => [uid, friendUid];
}

class RemoveFriend extends UserEvent {
  final String uid;
  final String friendUid;

  const RemoveFriend({required this.uid, required this.friendUid});

  @override
  List<Object?> get props => [uid, friendUid];
}

class UploadProfilePhoto extends UserEvent {
  final String uid;
  final String filePath;

  const UploadProfilePhoto({required this.uid, required this.filePath});

  @override
  List<Object?> get props => [uid, filePath];
}

class UpdateUserProfile extends UserEvent {
  final String uid;
  final String? displayName;
  final String? bio;
  final String? phoneNumber;

  const UpdateUserProfile({
    required this.uid,
    this.displayName,
    this.bio,
    this.phoneNumber,
  });

  @override
  List<Object?> get props => [uid, displayName, bio, phoneNumber];
}
