import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../config/fire_chat_settings.dart';
import '../utils/responsive_utils.dart';

/// Customizable loader widget
class CustomLoader extends StatelessWidget {
  final double? size;
  final Color? color;
  final double? strokeWidth;

  const CustomLoader({super.key, this.size, this.color, this.strokeWidth});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return Center(
      child: SizedBox(
        width: size ?? settings.loaderSize,
        height: size ?? settings.loaderSize,
        child: CircularProgressIndicator(
          strokeWidth: strokeWidth ?? settings.loaderStrokeWidth,
          valueColor: AlwaysStoppedAnimation<Color>(
            color ?? settings.loaderColor,
          ),
        ),
      ),
    );
  }
}

/// Responsive shimmer chat list item
class ShimmerChatListItem extends StatelessWidget {
  const ShimmerChatListItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveUtils.spacing16,
        vertical: ResponsiveUtils.verticalSpacing8,
      ),
      child: Row(
        children: [
          ShimmerLoader(
            child: CircleAvatar(
              radius: ResponsiveUtils.avatarSize,
              backgroundColor: Colors.grey[300],
            ),
          ),
          SizedBox(width: ResponsiveUtils.spacing16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerLoader(
                  child: Container(
                    height: 16.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(
                        ResponsiveUtils.borderRadius4,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: ResponsiveUtils.verticalSpacing8),
                ShimmerLoader(
                  child: Container(
                    height: 12.h,
                    width: 150.w,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(
                        ResponsiveUtils.borderRadius4,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Responsive shimmer message bubble
class ShimmerMessageBubble extends StatelessWidget {
  final bool isMe;

  const ShimmerMessageBubble({super.key, this.isMe = false});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ResponsiveUtils.spacing16,
          vertical: ResponsiveUtils.verticalSpacing4,
        ),
        child: ShimmerLoader(
          child: Container(
            width: 200.w,
            height: 60.h,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(
                ResponsiveUtils.borderRadius12,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Responsive shimmer story item
class ShimmerStoryItem extends StatelessWidget {
  const ShimmerStoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(ResponsiveUtils.spacing8),
      child: Column(
        children: [
          ShimmerLoader(
            child: Container(
              width: ResponsiveUtils.storyItemSize,
              height: ResponsiveUtils.storyItemSize,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
            ),
          ),
          SizedBox(height: ResponsiveUtils.verticalSpacing4),
          ShimmerLoader(
            child: Container(
              width: 50.w,
              height: 10.h,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(
                  ResponsiveUtils.borderRadius4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Responsive shimmer user list item
class ShimmerUserListItem extends StatelessWidget {
  const ShimmerUserListItem({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: ResponsiveUtils.spacing16,
        vertical: ResponsiveUtils.verticalSpacing8,
      ),
      leading: ShimmerLoader(
        child: CircleAvatar(
          radius: ResponsiveUtils.avatarSize,
          backgroundColor: Colors.grey[300],
        ),
      ),
      title: ShimmerLoader(
        child: Container(
          height: 16.h,
          width: 150.w,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(ResponsiveUtils.borderRadius4),
          ),
        ),
      ),
      subtitle: ShimmerLoader(
        child: Container(
          height: 12.h,
          width: 100.w,
          margin: EdgeInsets.only(top: ResponsiveUtils.verticalSpacing8),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(ResponsiveUtils.borderRadius4),
          ),
        ),
      ),
    );
  }
}

/// Shimmer loader for list items
class ShimmerLoader extends StatelessWidget {
  final Widget child;
  final Color? baseColor;
  final Color? highlightColor;

  const ShimmerLoader({
    super.key,
    required this.child,
    this.baseColor,
    this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return Shimmer.fromColors(
      baseColor: baseColor ?? settings.shimmerBaseColor,
      highlightColor: highlightColor ?? settings.shimmerHighlightColor,
      period: settings.shimmerDuration,
      child: child,
    );
  }
}
