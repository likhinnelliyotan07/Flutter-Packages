import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../config/fire_chat_settings.dart';

/// Responsive utility class for consistent sizing across the app
class ResponsiveUtils {
  static final FireChatSettings _settings = FireChatSettings.instance;

  // Text Sizes
  static double get appBarTitleSize => 20.sp;
  static double get chatMessageSize => 16.sp;
  static double get chatTimestampSize => 12.sp;
  static double get profileNameSize => 24.sp;
  static double get storyUsernameSize => 14.sp;
  static double get buttonTextSize => 16.sp;
  static double get hintTextSize => 14.sp;
  static double get captionTextSize => 12.sp;
  static double get smallTextSize => 10.sp;

  // Spacing
  static double get spacing4 => 4.w;
  static double get spacing8 => 8.w;
  static double get spacing12 => 12.w;
  static double get spacing16 => 16.w;
  static double get spacing20 => 20.w;
  static double get spacing24 => 24.w;
  static double get spacing32 => 32.w;

  // Vertical Spacing
  static double get verticalSpacing4 => 4.h;
  static double get verticalSpacing8 => 8.h;
  static double get verticalSpacing12 => 12.h;
  static double get verticalSpacing16 => 16.h;
  static double get verticalSpacing20 => 20.h;
  static double get verticalSpacing24 => 24.h;
  static double get verticalSpacing32 => 32.h;

  // Sizes
  static double get avatarSize => 50.w;
  static double get smallAvatarSize => 30.w;
  static double get largeAvatarSize => 100.w;
  static double get iconSize => 24.w;
  static double get smallIconSize => 16.w;
  static double get largeIconSize => 48.w;
  static double get buttonHeight => 48.h;
  static double get inputHeight => 48.h;
  static double get chatBubbleMaxWidth => 300.w;
  static double get chatBubblePadding => 12.w;
  static double get chatBubbleMargin => 8.w;
  static double get storyItemSize => 70.w;
  static double get profilePhotoSize => 100.w;
  static double get coverPhotoHeight => 200.h;

  // Border Radius
  static double get borderRadius4 => 4.r;
  static double get borderRadius8 => 8.r;
  static double get borderRadius12 => 12.r;
  static double get borderRadius16 => 16.r;
  static double get borderRadius24 => 24.r;
  static double get borderRadiusCircular => 999.r;

  // Get responsive text style
  static TextStyle getAppBarTitleStyle() {
    return TextStyle(
      fontSize: appBarTitleSize,
      fontWeight: FontWeight.bold,
      color: _settings.appBarTitleColor,
    );
  }

  static TextStyle getChatMessageStyle() {
    return TextStyle(
      fontSize: chatMessageSize,
      fontWeight: FontWeight.normal,
      color: _settings.chatMessageTextColor,
    );
  }

  static TextStyle getChatTimestampStyle() {
    return TextStyle(
      fontSize: chatTimestampSize,
      fontWeight: FontWeight.normal,
      color: _settings.chatTimestampColor,
    );
  }

  static TextStyle getProfileNameStyle() {
    return TextStyle(
      fontSize: profileNameSize,
      fontWeight: FontWeight.bold,
      color: _settings.profileNameColor,
    );
  }

  static TextStyle getStoryUsernameStyle() {
    return TextStyle(
      fontSize: storyUsernameSize,
      fontWeight: FontWeight.w600,
      color: _settings.storyUsernameColor,
    );
  }

  static TextStyle getButtonTextStyle() {
    return TextStyle(fontSize: buttonTextSize, fontWeight: FontWeight.w600);
  }

  static TextStyle getHintTextStyle() {
    return TextStyle(
      fontSize: hintTextSize,
      color: _settings.onSurfaceColor.withValues(alpha: 0.6),
    );
  }

  static TextStyle getCaptionTextStyle() {
    return TextStyle(
      fontSize: captionTextSize,
      color: _settings.onSurfaceColor.withValues(alpha: 0.7),
    );
  }

  static TextStyle getSmallTextStyle() {
    return TextStyle(
      fontSize: smallTextSize,
      color: _settings.onSurfaceColor.withValues(alpha: 0.6),
    );
  }
}
