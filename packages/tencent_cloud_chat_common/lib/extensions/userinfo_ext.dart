import 'package:tencent_cloud_chat_sdk/enum/user_info_allow_type.dart';
import 'package:tencent_cloud_chat_sdk/models/v2_tim_user_full_info.dart'
    if (dart.library.html) 'package:tencent_cloud_chat_sdk/web/compatible_models/v2_tim_user_full_info.dart';

extension UserinfoExt on V2TimUserFullInfo {
  bool get directToChat {
    return allowType == AllowType.V2TIM_FRIEND_ALLOW_ANY;
  }
}
