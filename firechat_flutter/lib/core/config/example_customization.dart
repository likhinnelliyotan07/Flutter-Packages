/// Example file showing how to customize FireChat settings
///
/// Copy the code from this file to your main.dart or a settings file
/// to customize the app appearance and behavior.

import 'package:flutter/material.dart';
import 'fire_chat_settings.dart';

void customizeFireChat() {
  final settings = FireChatSettings.instance;

  // Option 1: Use default settings (WhatsApp-like theme)
  settings.useDefaultSettings = true;

  // Option 2: Customize individual settings
  settings.useDefaultSettings = false;

  // Theme Colors
  settings.primaryColor = const Color(0xFF25D366); // WhatsApp green
  settings.secondaryColor = const Color(0xFF128C7E);
  settings.backgroundColor = const Color(0xFFECE5DD);
  settings.sentMessageColor = const Color(0xFFDCF8C6);
  settings.receivedMessageColor = Colors.white;

  // Text Styles
  settings.appBarTitleFontSize = 20;
  settings.appBarTitleFontWeight = FontWeight.bold;
  settings.chatMessageFontSize = 16;
  settings.chatTimestampFontSize = 12;

  // View Visibility
  settings.showProfileSection = true;
  settings.showStoriesSection = true;
  settings.showChatSection = true;
  settings.showCallButton = true;
  settings.showVideoCallButton = true;
  settings.showDeleteMessageOption = true;
  settings.showDeleteChatOption = true;
  settings.showReplyOption = true;
  settings.showMediaUploadOption = true;
  settings.showDocumentUploadOption = true;
  settings.showVideoUploadOption = true;

  // Profile Customization
  settings.showProfileBio = true;
  settings.showProfilePhone = true;
  settings.showProfileEmail = true;
  settings.showProfilePosts = true;
  settings.showProfileFollowers = true;
  settings.showProfileFollowing = true;
  settings.allowProfilePhotoEdit = true;
  settings.allowCoverPhotoEdit = true;
  // Note: profilePhotoSize and coverPhotoHeight are now getters using ResponsiveUtils

  // Chat Customization
  settings.showReadReceipts = true;
  settings.showTypingIndicator = true;
  settings.showOnlineStatus = true;
  settings.showLastSeen = true;
  settings.enableMessageReactions = true;
  settings.enableMessageForwarding = true;
  // Note: chatBubbleMaxWidth, chatBubblePadding, and chatBubbleMargin are now getters using ResponsiveUtils

  // Bubble Customization
  settings.sentMessageBorderRadius = const BorderRadius.only(
    topLeft: Radius.circular(8),
    topRight: Radius.circular(8),
    bottomLeft: Radius.circular(8),
    bottomRight: Radius.circular(4),
  );
  settings.receivedMessageBorderRadius = const BorderRadius.only(
    topLeft: Radius.circular(8),
    topRight: Radius.circular(8),
    bottomLeft: Radius.circular(4),
    bottomRight: Radius.circular(8),
  );
  settings.sentMessageBackgroundColor = const Color(0xFFDCF8C6);
  settings.receivedMessageBackgroundColor = Colors.white;

  // Story Customization
  settings.storyDurationHours = 24.0;
  settings.storyViewerAvatarSize = 40.0;
  settings.showStoryViewers = true;
  settings.allowStoryReplies = true;

  // Media Limits
  settings.maxImageSizeMB = 10;
  settings.maxVideoSizeMB = 100;
  settings.maxDocumentSizeMB = 50;

  // Option 3: Use the applyCustomSettings method
  settings.applyCustomSettings(
    primaryColor: Colors.purple,
    secondaryColor: Colors.pink,
    backgroundColor: Colors.grey[100]!,
    sentMessageColor: Colors.purple[100]!,
    receivedMessageColor: Colors.white,
    showProfileSection: true,
    showStoriesSection: true,
  );

  // Option 4: Reset to defaults
  settings.resetToDefaults();
}

/// Example: Instagram-like theme
void applyInstagramTheme() {
  final settings = FireChatSettings.instance;
  settings.useDefaultSettings = false;

  settings.primaryColor = const Color(0xFFE4405F); // Instagram pink
  settings.secondaryColor = const Color(0xFF833AB4); // Instagram purple
  settings.backgroundColor = Colors.white;
  settings.sentMessageColor = Colors.grey[200]!;
  settings.receivedMessageColor = Colors.white;

  // Gradient for stories
  settings.storyGradientStart = const Color(0xFFFF006E);
  settings.storyGradientEnd = const Color(0xFF8338EC);
}

/// Example: Dark theme
void applyDarkTheme() {
  final settings = FireChatSettings.instance;
  settings.useDefaultSettings = false;

  settings.primaryColor = Colors.blue;
  settings.backgroundColor = const Color(0xFF121212);
  settings.surfaceColor = const Color(0xFF1E1E1E);
  settings.onSurfaceColor = Colors.white;
  settings.sentMessageColor = Colors.blue[900]!;
  settings.receivedMessageColor = Colors.grey[800]!;
}
