import 'dart:async';

import 'package:common/common.dart';
import 'package:flutter/material.dart';
import 'package:tencent_cloud_chat_common/base/tencent_cloud_chat_state_widget.dart';
import 'package:tencent_cloud_chat_common/base/tencent_cloud_chat_theme_widget.dart';
import 'package:tencent_cloud_chat_common/data/contact/tencent_cloud_chat_contact_data.dart';
import 'package:tencent_cloud_chat_common/data/conversation/tencent_cloud_chat_conversation_data.dart';
import 'package:tencent_cloud_chat_common/data/theme/color/color_base.dart';
import 'package:tencent_cloud_chat_common/router/tencent_cloud_chat_navigator.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_common/widgets/shimmer/tencent_cloud_chat_list_shimmer.dart';
import 'package:tencent_cloud_chat_conversation/widgets/tencent_cloud_chat_conversation_item.dart';

class TencentCloudChatConversationList extends StatefulWidget {
  final V2TimConversation? currentConversation;

  const TencentCloudChatConversationList({
    super.key,
    this.currentConversation,
  });

  @override
  State<StatefulWidget> createState() =>
      TencentCloudChatConversationListState();
}

class TencentCloudChatConversationListState
    extends TencentCloudChatState<TencentCloudChatConversationList> {
  final Stream<TencentCloudChatConversationData<dynamic>>?
      _conversationDataStream = TencentCloudChat.instance.eventBusInstance
          .on<TencentCloudChatConversationData<dynamic>>(
              "TencentCloudChatConversationData");

  late StreamSubscription<TencentCloudChatConversationData<dynamic>>?
      _conversationDataSubscription;

  List<V2TimConversation> _conversationList =
      TencentCloudChat.instance.dataInstance.conversation.conversationList;

  bool _getDataEnd =
      TencentCloudChat.instance.dataInstance.conversation.isGetDataEnd;

  final Stream<TencentCloudChatContactData<dynamic>>? _contactDataStream =
      TencentCloudChat.instance.eventBusInstance
          .on<TencentCloudChatContactData<dynamic>>(
              "TencentCloudChatContactData");

  late StreamSubscription<TencentCloudChatContactData<dynamic>>?
      _contactDataSubscription;

  List<V2TimUserStatus> _userStatusList =
      TencentCloudChat.instance.dataInstance.contact.userStatus;

  _contactDataHandler(TencentCloudChatContactData data) {
    if (data.currentUpdatedFields ==
        TencentCloudChatContactDataKeys.userStatusList) {
      safeSetState(() {
        _userStatusList = data.userStatus;
      });
    }
  }

  _addContactDataListener() {
    _contactDataSubscription = _contactDataStream?.listen(_contactDataHandler);
  }

  _conversationDataHandler(TencentCloudChatConversationData data) {
    if (data.currentUpdatedFields ==
        TencentCloudChatConversationDataKeys.conversationList) {
      final conversationList = data.conversationList;
      safeSetState(() {
        _conversationList = conversationList;
      });
    } else if (data.currentUpdatedFields ==
        TencentCloudChatConversationDataKeys.getDataEnd) {
      final conversationList = data.conversationList;
      safeSetState(() {
        _conversationList = conversationList;
        _getDataEnd = data.isGetDataEnd;
      });
    }
  }

  _addConversationDataListener() {
    _conversationDataSubscription =
        _conversationDataStream?.listen(_conversationDataHandler);
  }

  @override
  void initState() {
    super.initState();
    _addConversationDataListener();
    _addContactDataListener();
  }

  @override
  void dispose() {
    super.dispose();
    _conversationDataSubscription?.cancel();
    _contactDataSubscription?.cancel();
  }

  bool getIsOnline(V2TimConversation conv) {
    bool res = false;
    if (conv.type == ConversationType.V2TIM_C2C) {
      String userID = conv.userID ?? "";
      if (userID.isNotEmpty) {
        int index =
            _userStatusList.indexWhere((element) => element.userID == userID);
        if (index > -1) {
          if (_userStatusList[index].statusType == 1) {
            res = true;
          }
        }
      }
    }
    return res;
  }

  Widget conversationListWidget() {
    var conv = _conversationList;
    Widget body = SliverList.builder(
      itemCount: conv.length,
      itemBuilder: (context, index) {
        var conversation = conv[index];
        var isOnline = getIsOnline(conversation);
        return TencentCloudChatConversationItem(
          conversation: conversation,
          isOnline: isOnline,
          isSelected: widget.currentConversation?.conversationID ==
                  conversation.conversationID &&
              TencentCloudChatUtils.checkString(
                      widget.currentConversation?.conversationID) !=
                  null,
        );
      },
    );

    body = CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: _HeaderSearch()),
        body,
      ],
    );

    // body = Container(
    //   decoration: const BoxDecoration(
    //       color: Colors.white,
    //       borderRadius: BorderRadius.vertical(top: Radius.circular(23))),
    //   child: body,
    // );

    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      removeBottom: true,
      child: body,
    );
  }

  Widget _noConversationWidget() {
    return Column(
      children: [
        const _HeaderSearch(),
        Expanded(
          child: Center(
            child: Text(tL10n.noConversation),
          ),
        ),
      ],
    );
  }

  Widget _conversationLoading() {
    return const TencentCloudChatListShimmer();
  }

  @override
  Widget defaultBuilder(BuildContext context) {
    var conversationList = _conversationList;
    var loaded = _getDataEnd;
    return TencentCloudChatThemeWidget(build: (ctx, colors, fontSize) {
      if (!loaded) {
        return _conversationLoading();
      }
      return conversationList.isNotEmpty
          ? conversationListWidget()
          : _noConversationWidget();
    });
  }
}

class _HeaderSearch extends StatelessWidget {
  const _HeaderSearch();

  @override
  Widget build(BuildContext context) {
    Widget search = Text(
      Tr.search,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Color.fromARGB(91, 88, 88, 88),
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );

    search = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AImage(
          I.search$png,
          width: 18,
          height: 18,
          color: Color.fromARGB(91, 88, 88, 88),
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 6),
        search,
      ],
    );
    search = Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: search,
    );

    search = Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: TencentCloudChatThemeColors.homeBgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: GestureDetector(
        onTap: () {
          navigateToGlobalSearch(context: context);
        },
        behavior: HitTestBehavior.opaque,
        child: search,
      ),
    );

    search = Container(
      padding: const EdgeInsets.only(top: 5, bottom: 5),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
      child: search,
    );

    search = Container(
      color: TencentCloudChatThemeColors.homeBgColor,
      child: search,
    );
    return search;
  }
}
