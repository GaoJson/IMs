

import 'package:tencent_cloud_chat_common/tencent_cloud_chat_common.dart';
import 'package:tencent_cloud_chat_sdk/enum/receive_message_opt.dart';

extension ConversationExt on V2TimConversation {
  /// 免打扰
  bool get isDisturb => recvOpt == ReceiveMsgOptType.kTIMRecvMsgOpt_Not_Notify;
}
