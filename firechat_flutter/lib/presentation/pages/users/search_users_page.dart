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
import '../friends/friends_page.dart';

class SearchUsersPage extends StatefulWidget {
  const SearchUsersPage({super.key});

  @override
  State<SearchUsersPage> createState() => _SearchUsersPageState();
}

class _SearchUsersPageState extends State<SearchUsersPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
          ),
          child: Scaffold(
            backgroundColor: settings.backgroundColor,
            appBar: AppBar(
              backgroundColor: settings.primaryColor,
              foregroundColor: settings.onPrimaryColor,
              title: TextField(
                controller: _searchController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search users...',
                  hintStyle: const TextStyle(color: Colors.white70),
                  border: InputBorder.none,
                  prefixIcon: Icon(settings.searchIcon, color: Colors.white),
                ),
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    context.read<UserBloc>().add(SearchUsers(query: value));
                  }
                },
              ),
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
                if (state is UsersLoaded) {
                  if (state.users.isEmpty) {
                    return Center(
                      child: Text(
                        'No users found',
                        style: TextStyle(
                          color: settings.onSurfaceColor.withValues(alpha: 0.7),
                        ),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: state.users.length,
                    itemBuilder: (context, index) {
                      final user = state.users[index];
                      final isFriend = authState.user.friends.contains(
                        user.uid,
                      );
                      final hasRequest = authState.user.friendRequests.contains(
                        user.uid,
                      );

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: user.photoUrl != null
                              ? NetworkImage(user.photoUrl!)
                              : null,
                          child: user.photoUrl == null
                              ? Icon(settings.profileIcon)
                              : null,
                        ),
                        title: Text(user.displayName ?? 'Unknown'),
                        subtitle: Text(user.email ?? ''),
                        trailing: isFriend
                            ? Icon(settings.checkIcon, color: Colors.green)
                            : hasRequest
                            ? const Text('Request sent')
                            : IconButton(
                                icon: Icon(settings.addFriendIcon),
                                onPressed: () {
                                  context.read<UserBloc>().add(
                                    SendFriendRequest(
                                      fromUid: authState.user.uid,
                                      toUid: user.uid,
                                    ),
                                  );
                                },
                              ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  FriendsPage(userId: user.uid),
                            ),
                          );
                        },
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
