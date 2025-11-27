import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/fire_chat_settings.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/widgets/custom_loader.dart';
import '../../bloc/user/user_bloc.dart';
import '../../bloc/user/user_event.dart';
import '../../bloc/user/user_state.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';

class FriendsPage extends StatelessWidget {
  final String userId;

  const FriendsPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        if (authState is! AuthAuthenticated) {
          return const Scaffold(body: CustomLoader());
        }

        return BlocProvider(
          create: (context) => UserBloc(
            userRepository: InjectionContainer.instance.userRepository,
          )..add(LoadFriends(userId: userId)),
          child: Scaffold(
            backgroundColor: settings.backgroundColor,
            appBar: AppBar(
              backgroundColor: settings.primaryColor,
              foregroundColor: settings.onPrimaryColor,
              title: Text('Friends', style: settings.appBarTitleStyle),
            ),
            body: BlocBuilder<UserBloc, UserState>(
              builder: (context, state) {
                if (state is UserLoading) {
                  return ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) =>
                        const ShimmerUserListItem(),
                  );
                }
                if (state is FriendsLoaded) {
                  if (state.friends.isEmpty) {
                    return Center(
                      child: Text(
                        'No friends',
                        style: TextStyle(
                          color: settings.onSurfaceColor.withValues(alpha: 0.7),
                        ),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: state.friends.length,
                    itemBuilder: (context, index) {
                      final friend = state.friends[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: friend.photoUrl != null
                              ? NetworkImage(friend.photoUrl!)
                              : null,
                          child: friend.photoUrl == null
                              ? Icon(settings.profileIcon)
                              : null,
                        ),
                        title: Text(friend.displayName ?? 'Unknown'),
                        subtitle: Text(friend.email ?? ''),
                        trailing: userId == authState.user.uid
                            ? IconButton(
                                icon: Icon(settings.deleteIcon),
                                onPressed: () {
                                  context.read<UserBloc>().add(
                                    RemoveFriend(
                                      uid: authState.user.uid,
                                      friendUid: friend.uid,
                                    ),
                                  );
                                },
                              )
                            : null,
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        );
      },
    );
  }
}
