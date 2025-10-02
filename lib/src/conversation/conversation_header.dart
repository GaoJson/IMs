import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tencent_cloud_chat_common/base/tencent_cloud_chat_state_widget.dart';
import 'package:tencent_cloud_chat_common/data/theme/color/light.dart';
import 'package:tencent_cloud_chat_common/data/theme/tencent_cloud_chat_theme_model.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';
import 'package:tencent_cloud_chat_demo/src/widgets/avatar.dart';

class ConversationHeader extends StatefulWidget {
  const ConversationHeader({super.key});

  @override
  State<ConversationHeader> createState() => _ConversationHeaderState();
}

class _ConversationHeaderState
    extends TencentCloudChatState<ConversationHeader> {
  @override
  void initState() {
    super.initState();
    init();
  }

  StreamSubscription? sub;
  void init() {
    sub = TencentCloudChat.instance.eventBusInstance
        .on("TencentCloudChatBasicData")
        ?.listen((data) {
      if (!mounted) return;
      setState(() {});
    });
    // final model = TencentCloudChat.instance.dataInstance.theme.themeModel;
    // TencentCloudChat.instance.dataInstance.theme.themeModel =
    //     TencentCloudChatThemeModel(
    //         lightTheme: LightTencentCloudChatColors(
    //   backgroundColor: const Color.fromARGB(255, 241, 241, 241),
    // ));
  }

  @override
  void dispose() {
    sub?.cancel();
    super.dispose();
  }

  @override
  Widget defaultBuilder(BuildContext context) {
    return mobileBuilder(context);
  }

  @override
  Widget mobileBuilder(BuildContext context) {
    final data = TencentCloudChat.instance.dataInstance.basic.currentUser;
    if (data == null) return Container();

    Widget child = Avatar(imgUrl: data.faceUrl, text: data.nickName, size: 32);

    child = Row(
      children: [
        child,
        const SizedBox(width: 10),
        Column(
          children: [
            Text(
              data.nickName ?? '',
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        )
      ],
    );

    child = SafeArea(bottom: false, child: child);
    child = Container(
      color: const Color.fromARGB(255, 240, 242, 243),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: child,
    );
    return child;
  }
}
