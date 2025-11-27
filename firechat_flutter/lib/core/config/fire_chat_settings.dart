import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/responsive_utils.dart';

/// Central configuration file for FireChat
/// All customization options can be managed from here
class FireChatSettings {
  // Singleton pattern
  static FireChatSettings? _instance;
  static FireChatSettings get instance => _instance ??= FireChatSettings._();
  FireChatSettings._();

  // Use default settings
  bool useDefaultSettings = true;

  // ==================== THEME COLORS ====================
  ColorScheme get colorScheme {
    if (useDefaultSettings) {
      return _defaultColorScheme;
    }
    return ColorScheme(
      brightness: _brightness,
      primary: primaryColor,
      onPrimary: onPrimaryColor,
      secondary: secondaryColor,
      onSecondary: onSecondaryColor,
      error: errorColor,
      onError: onErrorColor,
      surface: surfaceColor,
      onSurface: onSurfaceColor,
    );
  }

  Brightness _brightness = Brightness.light;
  Color primaryColor = const Color(0xFF25D366); // WhatsApp green
  Color onPrimaryColor = Colors.white;
  Color secondaryColor = const Color(0xFF128C7E);
  Color onSecondaryColor = Colors.white;
  Color errorColor = Colors.red;
  Color onErrorColor = Colors.white;
  Color surfaceColor = Colors.white;
  Color onSurfaceColor = Colors.black87;
  Color backgroundColor = const Color(0xFFECE5DD);
  Color onBackgroundColor = Colors.black87;

  // Chat specific colors
  Color sentMessageColor = const Color(0xFFDCF8C6);
  Color receivedMessageColor = Colors.white;
  Color typingIndicatorColor = const Color(0xFF25D366);
  Color onlineIndicatorColor = Colors.green;
  Color offlineIndicatorColor = Colors.grey;

  // Story colors
  Color storyGradientStart = const Color(0xFFFF006E);
  Color storyGradientEnd = const Color(0xFF8338EC);
  Color storyBorderColor = Colors.white;

  // Profile colors
  Color profileBackgroundColor = Colors.white;
  Color profileHeaderColor = const Color(0xFF128C7E);
  Color profileTextColor = Colors.black87;

  // Default color scheme
  ColorScheme get _defaultColorScheme => ColorScheme.fromSeed(
    seedColor: const Color(0xFF25D366),
    brightness: Brightness.light,
  );

  // ==================== TEXT STYLES ====================
  TextStyle get appBarTitleStyle {
    if (useDefaultSettings) {
      return ResponsiveUtils.getAppBarTitleStyle();
    }
    return TextStyle(
      fontSize: appBarTitleFontSize.sp,
      fontWeight: appBarTitleFontWeight,
      color: appBarTitleColor,
    );
  }

  double appBarTitleFontSize = 20;
  FontWeight appBarTitleFontWeight = FontWeight.bold;
  Color appBarTitleColor = Colors.white;

  TextStyle get chatMessageTextStyle {
    if (useDefaultSettings) {
      return ResponsiveUtils.getChatMessageStyle();
    }
    return TextStyle(
      fontSize: chatMessageFontSize.sp,
      fontWeight: chatMessageFontWeight,
      color: chatMessageTextColor,
    );
  }

  double chatMessageFontSize = 16;
  FontWeight chatMessageFontWeight = FontWeight.normal;
  Color chatMessageTextColor = Colors.black87;

  TextStyle get chatTimestampStyle {
    if (useDefaultSettings) {
      return ResponsiveUtils.getChatTimestampStyle();
    }
    return TextStyle(
      fontSize: chatTimestampFontSize.sp,
      fontWeight: chatTimestampFontWeight,
      color: chatTimestampColor,
    );
  }

  double chatTimestampFontSize = 12;
  FontWeight chatTimestampFontWeight = FontWeight.normal;
  Color chatTimestampColor = Colors.grey;

  TextStyle get profileNameStyle {
    if (useDefaultSettings) {
      return ResponsiveUtils.getProfileNameStyle();
    }
    return TextStyle(
      fontSize: profileNameFontSize.sp,
      fontWeight: profileNameFontWeight,
      color: profileNameColor,
    );
  }

  double profileNameFontSize = 24;
  FontWeight profileNameFontWeight = FontWeight.bold;
  Color profileNameColor = Colors.black87;

  TextStyle get storyUsernameStyle {
    if (useDefaultSettings) {
      return ResponsiveUtils.getStoryUsernameStyle();
    }
    return TextStyle(
      fontSize: storyUsernameFontSize.sp,
      fontWeight: storyUsernameFontWeight,
      color: storyUsernameColor,
    );
  }

  double storyUsernameFontSize = 14;
  FontWeight storyUsernameFontWeight = FontWeight.w600;
  Color storyUsernameColor = Colors.white;

  // ==================== VIEW VISIBILITY ====================
  bool showProfileSection = true;
  bool showStoriesSection = true;
  bool showChatSection = true;
  bool showFriendsSection = true;
  bool showCallButton = true;
  bool showVideoCallButton = true;
  bool showDeleteMessageOption = true;
  bool showDeleteChatOption = true;
  bool showReplyOption = true;
  bool showMediaUploadOption = true;
  bool showDocumentUploadOption = true;
  bool showVideoUploadOption = true;

  // ==================== PROFILE CUSTOMIZATION ====================
  bool showProfileBio = true;
  bool showProfilePhone = true;
  bool showProfileEmail = true;
  bool showProfilePosts = true;
  bool showProfileFollowers = true;
  bool showProfileFollowing = true;
  bool allowProfilePhotoEdit = true;
  bool allowCoverPhotoEdit = true;
  double get profilePhotoSize => ResponsiveUtils.profilePhotoSize;
  double get coverPhotoHeight => ResponsiveUtils.coverPhotoHeight;

  // ==================== CHAT CUSTOMIZATION ====================
  bool showReadReceipts = true;
  bool showTypingIndicator = true;
  bool showOnlineStatus = true;
  bool showLastSeen = true;
  bool enableMessageReactions = true;
  bool enableMessageForwarding = true;
  double get chatBubbleMaxWidth => ResponsiveUtils.chatBubbleMaxWidth;
  double get chatBubblePadding => ResponsiveUtils.chatBubblePadding;
  double get chatBubbleMargin => ResponsiveUtils.chatBubbleMargin;

  // ==================== BUBBLE CUSTOMIZATION ====================
  BorderRadius sentMessageBorderRadius = const BorderRadius.only(
    topLeft: Radius.circular(8),
    topRight: Radius.circular(8),
    bottomLeft: Radius.circular(8),
    bottomRight: Radius.circular(4),
  );

  BorderRadius receivedMessageBorderRadius = const BorderRadius.only(
    topLeft: Radius.circular(8),
    topRight: Radius.circular(8),
    bottomLeft: Radius.circular(4),
    bottomRight: Radius.circular(8),
  );

  Color sentMessageBackgroundColor = const Color(0xFFDCF8C6);
  Color receivedMessageBackgroundColor = Colors.white;
  Color sentMessageTextColor = Colors.black87;
  Color receivedMessageTextColor = Colors.black87;

  // ==================== STORY CUSTOMIZATION ====================
  double storyDurationHours = 24.0;
  double storyViewerAvatarSize = 40.0;
  bool showStoryViewers = true;
  bool allowStoryReplies = true;

  // ==================== ICON CUSTOMIZATION ====================
  IconData get chatIcon => useDefaultSettings ? Icons.chat : _chatIcon;
  IconData _chatIcon = Icons.chat;

  IconData get callIcon => useDefaultSettings ? Icons.call : _callIcon;
  IconData _callIcon = Icons.call;

  IconData get videoCallIcon =>
      useDefaultSettings ? Icons.videocam : _videoCallIcon;
  IconData _videoCallIcon = Icons.videocam;

  IconData get sendIcon => useDefaultSettings ? Icons.send : _sendIcon;
  IconData _sendIcon = Icons.send;

  IconData get attachIcon =>
      useDefaultSettings ? Icons.attach_file : _attachIcon;
  IconData _attachIcon = Icons.attach_file;

  IconData get imageIcon => useDefaultSettings ? Icons.image : _imageIcon;
  IconData _imageIcon = Icons.image;

  IconData get videoIcon => useDefaultSettings ? Icons.videocam : _videoIcon;
  IconData _videoIcon = Icons.videocam;

  IconData get documentIcon =>
      useDefaultSettings ? Icons.insert_drive_file : _documentIcon;
  IconData _documentIcon = Icons.insert_drive_file;

  IconData get storyIcon =>
      useDefaultSettings ? Icons.auto_stories : _storyIcon;
  IconData _storyIcon = Icons.auto_stories;

  IconData get addStoryIcon => useDefaultSettings ? Icons.add : _addStoryIcon;
  IconData _addStoryIcon = Icons.add;

  IconData get profileIcon => useDefaultSettings ? Icons.person : _profileIcon;
  IconData _profileIcon = Icons.person;

  IconData get editIcon => useDefaultSettings ? Icons.edit : _editIcon;
  IconData _editIcon = Icons.edit;

  IconData get settingsIcon =>
      useDefaultSettings ? Icons.settings : _settingsIcon;
  IconData _settingsIcon = Icons.settings;

  IconData get logoutIcon => useDefaultSettings ? Icons.logout : _logoutIcon;
  IconData _logoutIcon = Icons.logout;

  IconData get searchIcon => useDefaultSettings ? Icons.search : _searchIcon;
  IconData _searchIcon = Icons.search;

  IconData get moreVertIcon =>
      useDefaultSettings ? Icons.more_vert : _moreVertIcon;
  IconData _moreVertIcon = Icons.more_vert;

  IconData get deleteIcon => useDefaultSettings ? Icons.delete : _deleteIcon;
  IconData _deleteIcon = Icons.delete;

  IconData get replyIcon => useDefaultSettings ? Icons.reply : _replyIcon;
  IconData _replyIcon = Icons.reply;

  IconData get playIcon =>
      useDefaultSettings ? Icons.play_circle_outline : _playIcon;
  IconData _playIcon = Icons.play_circle_outline;

  IconData get checkIcon => useDefaultSettings ? Icons.done : _checkIcon;
  IconData _checkIcon = Icons.done;

  IconData get checkAllIcon =>
      useDefaultSettings ? Icons.done_all : _checkAllIcon;
  IconData _checkAllIcon = Icons.done_all;

  IconData get addFriendIcon =>
      useDefaultSettings ? Icons.person_add : _addFriendIcon;
  IconData _addFriendIcon = Icons.person_add;

  IconData get groupIcon => useDefaultSettings ? Icons.group : _groupIcon;
  IconData _groupIcon = Icons.group;

  IconData get cameraIcon =>
      useDefaultSettings ? Icons.camera_alt : _cameraIcon;
  IconData _cameraIcon = Icons.camera_alt;

  IconData get galleryIcon =>
      useDefaultSettings ? Icons.photo_library : _galleryIcon;
  IconData _galleryIcon = Icons.photo_library;

  /// Set custom icons
  void setCustomIcons({
    IconData? chatIcon,
    IconData? callIcon,
    IconData? videoCallIcon,
    IconData? sendIcon,
    IconData? attachIcon,
    IconData? imageIcon,
    IconData? videoIcon,
    IconData? documentIcon,
    IconData? storyIcon,
    IconData? addStoryIcon,
    IconData? profileIcon,
    IconData? editIcon,
    IconData? settingsIcon,
    IconData? logoutIcon,
    IconData? searchIcon,
    IconData? moreVertIcon,
    IconData? deleteIcon,
    IconData? replyIcon,
    IconData? playIcon,
    IconData? checkIcon,
    IconData? checkAllIcon,
    IconData? addFriendIcon,
    IconData? groupIcon,
    IconData? cameraIcon,
    IconData? galleryIcon,
  }) {
    useDefaultSettings = false;
    if (chatIcon != null) _chatIcon = chatIcon;
    if (callIcon != null) _callIcon = callIcon;
    if (videoCallIcon != null) _videoCallIcon = videoCallIcon;
    if (sendIcon != null) _sendIcon = sendIcon;
    if (attachIcon != null) _attachIcon = attachIcon;
    if (imageIcon != null) _imageIcon = imageIcon;
    if (videoIcon != null) _videoIcon = videoIcon;
    if (documentIcon != null) _documentIcon = documentIcon;
    if (storyIcon != null) _storyIcon = storyIcon;
    if (addStoryIcon != null) _addStoryIcon = addStoryIcon;
    if (profileIcon != null) _profileIcon = profileIcon;
    if (editIcon != null) _editIcon = editIcon;
    if (settingsIcon != null) _settingsIcon = settingsIcon;
    if (logoutIcon != null) _logoutIcon = logoutIcon;
    if (searchIcon != null) _searchIcon = searchIcon;
    if (moreVertIcon != null) _moreVertIcon = moreVertIcon;
    if (deleteIcon != null) _deleteIcon = deleteIcon;
    if (replyIcon != null) _replyIcon = replyIcon;
    if (playIcon != null) _playIcon = playIcon;
    if (checkIcon != null) _checkIcon = checkIcon;
    if (checkAllIcon != null) _checkAllIcon = checkAllIcon;
    if (addFriendIcon != null) _addFriendIcon = addFriendIcon;
    if (groupIcon != null) _groupIcon = groupIcon;
    if (cameraIcon != null) _cameraIcon = cameraIcon;
    if (galleryIcon != null) _galleryIcon = galleryIcon;
  }

  // ==================== LOADER CUSTOMIZATION ====================
  double get loaderSize => 40.w;
  double get loaderStrokeWidth => 4.w;
  Color loaderColor = const Color(0xFF25D366);

  // Shimmer colors
  Color shimmerBaseColor = Colors.grey[300]!;
  Color shimmerHighlightColor = Colors.grey[100]!;

  // Loader type: 'circular', 'linear', 'shimmer'
  String loaderType = 'circular';

  // Shimmer settings
  Duration shimmerDuration = const Duration(milliseconds: 1500);
  bool enableShimmer = true;

  // ==================== OTHER SETTINGS ====================
  int maxImageSizeMB = 10;
  int maxVideoSizeMB = 100;
  int maxDocumentSizeMB = 50;
  List<String> allowedImageFormats = ['jpg', 'jpeg', 'png', 'gif', 'webp'];
  List<String> allowedVideoFormats = ['mp4', 'mov', 'avi', 'mkv'];
  List<String> allowedDocumentFormats = ['pdf', 'doc', 'docx', 'txt'];

  // ==================== METHODS ====================
  /// Apply custom settings
  void applyCustomSettings({
    Color? primaryColor,
    Color? secondaryColor,
    Color? backgroundColor,
    Color? sentMessageColor,
    Color? receivedMessageColor,
    TextStyle? appBarTitleStyle,
    TextStyle? chatMessageTextStyle,
    bool? showProfileSection,
    bool? showStoriesSection,
    // Add more parameters as needed
  }) {
    useDefaultSettings = false;
    if (primaryColor != null) this.primaryColor = primaryColor;
    if (secondaryColor != null) this.secondaryColor = secondaryColor;
    if (backgroundColor != null) this.backgroundColor = backgroundColor;
    if (sentMessageColor != null) this.sentMessageColor = sentMessageColor;
    if (receivedMessageColor != null) {
      this.receivedMessageColor = receivedMessageColor;
    }
    if (showProfileSection != null) {
      this.showProfileSection = showProfileSection;
    }
    if (showStoriesSection != null) {
      this.showStoriesSection = showStoriesSection;
    }
  }

  /// Reset to default settings
  void resetToDefaults() {
    useDefaultSettings = true;
    _brightness = Brightness.light;
    primaryColor = const Color(0xFF25D366);
    onPrimaryColor = Colors.white;
    secondaryColor = const Color(0xFF128C7E);
    // Reset all other settings to defaults...
  }
}
