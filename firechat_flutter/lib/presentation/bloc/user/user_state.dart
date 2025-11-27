import 'package:equatable/equatable.dart';
import '../../../domain/entities/user_entity.dart';

abstract class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UsersLoaded extends UserState {
  final List<UserEntity> users;

  const UsersLoaded({required this.users});

  @override
  List<Object?> get props => [users];
}

class FriendsLoaded extends UserState {
  final List<UserEntity> friends;

  const FriendsLoaded({required this.friends});

  @override
  List<Object?> get props => [friends];
}

class UserUpdated extends UserState {
  final UserEntity user;

  const UserUpdated({required this.user});

  @override
  List<Object?> get props => [user];
}

class UserError extends UserState {
  final String message;

  const UserError({required this.message});

  @override
  List<Object?> get props => [message];
}
