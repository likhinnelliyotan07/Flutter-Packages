import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../../core/config/fire_chat_settings.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/widgets/custom_loader.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../bloc/chat/chat_bloc.dart';
import '../../bloc/chat/chat_event.dart';
import '../../bloc/chat/chat_state.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';
import 'chat_page.dart';
import '../users/new_chat_page.dart';
import '../users/search_users_page.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        if (authState is! AuthAuthenticated) {
          return const Scaffold(body: CustomLoader());
        }

        return BlocProvider(
          create: (context) => ChatBloc(
            chatRepository: InjectionContainer.instance.chatRepository,
          )..add(LoadChats(userId: authState.user.uid)),
          child: Scaffold(
            backgroundColor: settings.backgroundColor,
            appBar: AppBar(
              backgroundColor: settings.primaryColor,
              foregroundColor: settings.onPrimaryColor,
              title: Text(
                'Chats',
                style: ResponsiveUtils.getAppBarTitleStyle(),
              ),
              actions: [
                IconButton(
                  icon: Icon(
                    settings.searchIcon,
                    size: ResponsiveUtils.iconSize,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SearchUsersPage(),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(
                    settings.moreVertIcon,
                    size: ResponsiveUtils.iconSize,
                  ),
                  onPressed: () {
                    // TODO: Implement menu
                  },
                ),
              ],
            ),
            body: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                if (state is ChatLoading) {
                  return ListView.builder(
                    itemCount: 10,
                    itemBuilder: (context, index) =>
                        const ShimmerChatListItem(),
                  );
                }
                if (state is ChatsLoaded) {
                  if (state.chats.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            settings.chatIcon,
                            size: 80.w,
                            color: settings.onSurfaceColor.withValues(
                              alpha: 0.5,
                            ),
                          ),
                          SizedBox(height: ResponsiveUtils.verticalSpacing16),
                          Text(
                            'No chats yet',
                            style: ResponsiveUtils.getCaptionTextStyle(),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: state.chats.length,
                    padding: EdgeInsets.symmetric(
                      vertical: ResponsiveUtils.verticalSpacing8,
                    ),
                    itemBuilder: (context, index) {
                      final chat = state.chats[index];
                      return ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: ResponsiveUtils.spacing16,
                          vertical: ResponsiveUtils.verticalSpacing8,
                        ),
                        leading: CircleAvatar(
                          radius: ResponsiveUtils.avatarSize,
                          backgroundImage: chat.photoUrl != null
                              ? NetworkImage(chat.photoUrl!)
                              : null,
                          child: chat.photoUrl == null
                              ? Icon(
                                  settings.profileIcon,
                                  size: ResponsiveUtils.iconSize,
                                )
                              : null,
                        ),
                        title: Text(
                          chat.name ?? 'Unknown',
                          style: ResponsiveUtils.getChatMessageStyle().copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          chat.lastMessage?.content ?? 'No messages',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: ResponsiveUtils.getChatTimestampStyle(),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (chat.lastMessageTime != null)
                              Text(
                                timeago.format(chat.lastMessageTime!),
                                style: ResponsiveUtils.getSmallTextStyle(),
                              ),
                            if (chat.unreadCount > 0) ...[
                              SizedBox(
                                height: ResponsiveUtils.verticalSpacing4,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: ResponsiveUtils.spacing8,
                                  vertical: ResponsiveUtils.verticalSpacing4,
                                ),
                                decoration: BoxDecoration(
                                  color: settings.primaryColor,
                                  borderRadius: BorderRadius.circular(
                                    ResponsiveUtils.borderRadiusCircular,
                                  ),
                                ),
                                child: Text(
                                  '${chat.unreadCount}',
                                  style: ResponsiveUtils.getSmallTextStyle()
                                      .copyWith(
                                        color: settings.onPrimaryColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChatPage(
                                chatId: chat.id,
                                receiverName: chat.name,
                                receiverPhotoUrl: chat.photoUrl,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
                if (state is ChatError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: ResponsiveUtils.getChatMessageStyle(),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NewChatPage()),
                );
              },
              backgroundColor: settings.primaryColor,
              child: Icon(settings.chatIcon, size: ResponsiveUtils.iconSize),
            ),
          ),
        );
      },
    );
  }
}
