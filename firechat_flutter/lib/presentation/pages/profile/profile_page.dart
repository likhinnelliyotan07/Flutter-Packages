import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/fire_chat_settings.dart';
import '../../../core/widgets/custom_loader.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import 'edit_profile_page.dart';
import '../settings/settings_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is! AuthAuthenticated) {
          return const Scaffold(body: CustomLoader());
        }

        final user = state.user;
        return Scaffold(
          backgroundColor: settings.backgroundColor,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: settings.profileHeaderColor,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          settings.primaryColor,
                          settings.secondaryColor,
                        ],
                      ),
                    ),
                    child: Center(
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: user.photoUrl != null
                            ? NetworkImage(user.photoUrl!)
                            : null,
                        child: user.photoUrl == null
                            ? const Icon(Icons.person, size: 50)
                            : null,
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          user.displayName ?? 'Unknown',
                          style: settings.profileNameStyle,
                        ),
                      ),
                      if (settings.showProfileBio && user.bio != null) ...[
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            user.bio!,
                            style: settings.chatMessageTextStyle,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      if (settings.showProfilePhone && user.phoneNumber != null)
                        _ProfileItem(
                          icon: Icons.phone,
                          label: 'Phone',
                          value: user.phoneNumber!,
                        ),
                      if (settings.showProfileEmail && user.email != null)
                        _ProfileItem(
                          icon: Icons.email,
                          label: 'Email',
                          value: user.email!,
                        ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          if (settings.showProfileFollowers)
                            _StatItem(
                              count: user.friends.length.toString(),
                              label: 'Friends',
                            ),
                          if (settings.showProfileFollowing)
                            _StatItem(
                              count: user.friendRequests.length.toString(),
                              label: 'Requests',
                            ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      ListTile(
                        leading: Icon(settings.editIcon),
                        title: const Text('Edit Profile'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const EditProfilePage(),
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: Icon(settings.settingsIcon),
                        title: const Text('Settings'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SettingsPage(),
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: Icon(settings.logoutIcon),
                        title: const Text('Sign Out'),
                        onTap: () {
                          context.read<AuthBloc>().add(SignOutRequested());
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: settings.primaryColor, size: 20),
          const SizedBox(width: 16),
          Text(
            '$label: ',
            style: settings.chatMessageTextStyle.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(child: Text(value, style: settings.chatMessageTextStyle)),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String count;
  final String label;

  const _StatItem({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return Column(
      children: [
        Text(count, style: settings.profileNameStyle.copyWith(fontSize: 20)),
        Text(label, style: settings.chatTimestampStyle),
      ],
    );
  }
}
