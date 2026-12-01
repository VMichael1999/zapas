import 'package:equatable/equatable.dart';

class AppNotification extends Equatable {
  const AppNotification({
    required this.id,
    required this.iconKey,
    required this.isUnread,
    required this.title,
    required this.body,
    required this.timeAgo,
  });

  final String id;
  final String iconKey;
  final bool isUnread;
  final String title;
  final String body;
  final String timeAgo;

  AppNotification copyWith({bool? isUnread}) {
    return AppNotification(
      id: id,
      iconKey: iconKey,
      isUnread: isUnread ?? this.isUnread,
      title: title,
      body: body,
      timeAgo: timeAgo,
    );
  }

  @override
  List<Object?> get props => [id, iconKey, isUnread, title, body, timeAgo];
}
