import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/user_repository.dart';
import '../../../domain/entities/user_entity.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;

  UserBloc({required this.userRepository}) : super(UserInitial()) {
    on<SearchUsers>(_onSearchUsers);
    on<LoadFriends>(_onLoadFriends);
    on<SendFriendRequest>(_onSendFriendRequest);
    on<AcceptFriendRequest>(_onAcceptFriendRequest);
    on<RejectFriendRequest>(_onRejectFriendRequest);
    on<RemoveFriend>(_onRemoveFriend);
    on<UploadProfilePhoto>(_onUploadProfilePhoto);
    on<UpdateUserProfile>(_onUpdateUserProfile);
  }

  Future<void> _onSearchUsers(
    SearchUsers event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoading());
    try {
      final users = await userRepository.searchUsers(event.query);
      emit(UsersLoaded(users: users));
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> _onLoadFriends(
    LoadFriends event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoading());
    try {
      final friends = await userRepository.getFriends(event.userId);
      emit(FriendsLoaded(friends: friends));
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> _onSendFriendRequest(
    SendFriendRequest event,
    Emitter<UserState> emit,
  ) async {
    try {
      await userRepository.sendFriendRequest(event.fromUid, event.toUid);
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> _onAcceptFriendRequest(
    AcceptFriendRequest event,
    Emitter<UserState> emit,
  ) async {
    try {
      await userRepository.acceptFriendRequest(event.uid, event.friendUid);
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> _onRejectFriendRequest(
    RejectFriendRequest event,
    Emitter<UserState> emit,
  ) async {
    try {
      await userRepository.rejectFriendRequest(event.uid, event.friendUid);
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> _onRemoveFriend(
    RemoveFriend event,
    Emitter<UserState> emit,
  ) async {
    try {
      await userRepository.removeFriend(event.uid, event.friendUid);
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> _onUploadProfilePhoto(
    UploadProfilePhoto event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoading());
    try {
      await userRepository.uploadProfilePhoto(event.uid, event.filePath);
      final user = await userRepository.getUser(event.uid);
      if (user != null) {
        emit(UserUpdated(user: user));
      }
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> _onUpdateUserProfile(
    UpdateUserProfile event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoading());
    try {
      UserEntity? currentUser = await userRepository.getUser(event.uid);
      

      currentUser ??= await userRepository.createUser(event.uid, {
        'displayName': event.displayName,
        'photoUrl': null,
        'phoneNumber': null,
        'bio': null,
        'isOnline': false,
        'lastSeen': null,
        'createdAt': DateTime.now(),
        'updatedAt': DateTime.now(),
      });

      // Create updated user entity
      final updatedUser = UserEntity(
        uid: event.uid,
        email: currentUser.email,
        displayName: event.displayName ?? currentUser.displayName,
        photoUrl: currentUser.photoUrl,
        phoneNumber: event.phoneNumber ?? currentUser.phoneNumber,
        bio: event.bio ?? currentUser.bio,
        isOnline: currentUser.isOnline,
        lastSeen: currentUser.lastSeen,
        friends: currentUser.friends,
        friendRequests: currentUser.friendRequests,
        createdAt: currentUser.createdAt,
        updatedAt: DateTime.now(),
      );
      await userRepository.updateUser(updatedUser);
      emit(UserUpdated(user: updatedUser));
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }
}
