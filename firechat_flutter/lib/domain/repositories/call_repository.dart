import '../entities/call_entity.dart';

abstract class CallRepository {
  Future<CallEntity> initiateCall(
    String callerId,
    String receiverId, {
    String? groupId,
    CallType type = CallType.voice,
  });
  Future<void> answerCall(String callId);
  Future<void> rejectCall(String callId);
  Future<void> endCall(String callId);
  Stream<CallEntity?> getIncomingCallStream(String userId);
}
