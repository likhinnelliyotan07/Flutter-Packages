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
import '../chats/chat_page.dart';

class NewChatPage extends StatefulWidget {
  const NewChatPage({super.key});

  @override
  State<NewChatPage> createState() => _NewChatPageState();
}

class _NewChatPageState extends State<NewChatPage> {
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
              title: Text('New Chat', style: settings.appBarTitleStyle),
            ),
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search users...',
                      prefixIcon: Icon(settings.searchIcon),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        context.read<UserBloc>().add(SearchUsers(query: value));
                      }
                    },
                  ),
                ),
                Expanded(
                  child: BlocBuilder<UserBloc, UserState>(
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
                                color: settings.onSurfaceColor.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                            ),
                          );
                        }
                        return ListView.builder(
                          itemCount: state.users.length,
                          itemBuilder: (context, index) {
                            final user = state.users[index];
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
                              onTap: () async {
                                // Create or get chat
                                final chatRepository =
                                    InjectionContainer.instance.chatRepository;
                                final chats = await chatRepository.getChats(
                                  authState.user.uid,
                                );
                                var existingChat = chats
                                    .where(
                                      (chat) =>
                                          chat.participants.contains(user.uid),
                                    )
                                    .firstOrNull;

                                final chat =
                                    existingChat ??
                                    await chatRepository.createChat([
                                      authState.user.uid,
                                      user.uid,
                                    ]);

                                if (!context.mounted) return;
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ChatPage(
                                      chatId: chat.id,
                                      receiverName: user.displayName,
                                      receiverPhotoUrl: user.photoUrl,
                                    ),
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
              ],
            ),
          ),
        );
      },
    );
  }
}
