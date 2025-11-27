import 'package:equatable/equatable.dart';

enum CallType { voice, video }

enum CallStatus { calling, ringing, answered, rejected, missed, ended }

class CallEntity extends Equatable {
  final String id;
  final String callerId;
  final String receiverId;
  final String? groupId;
  final CallType type;
  final CallStatus status;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int? duration; // in seconds

  const CallEntity({
    required this.id,
    required this.callerId,
    required this.receiverId,
    this.groupId,
    required this.type,
    required this.status,
    required this.startedAt,
    this.endedAt,
    this.duration,
  });

  @override
  List<Object?> get props => [
    id,
    callerId,
    receiverId,
    groupId,
    type,
    status,
    startedAt,
    endedAt,
    duration,
  ];
}
