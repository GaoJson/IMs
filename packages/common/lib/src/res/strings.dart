// ignore_for_file: non_constant_identifier_names

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'lang/en_US.dart';
import 'lang/id_ID.dart';
import 'lang/ja_JP.dart';
import 'lang/ko_KR.dart';
import 'lang/ms_MY.dart';
import 'lang/th_TH.dart';
import 'lang/vi_VN.dart';
import 'lang/zh_CN.dart';
import 'lang/zh_HK.dart';

class TranslationService extends Translations {
  static Locale? get locale => Get.deviceLocale;
  static const fallbackLocale = Locale('en', 'US');

  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': en_US,
        'zh_CN': zh_CN,
        'id_ID': id_ID,
        'ja_JP': ja_JP,
        'ko_KR': ko_KR,
        'ms_MY': ms_MY,
        'th_TH': th_TH,
        'vi_VN': vi_VN,
        'zh_HK': zh_HK,
      };
}

final _richReg = RegExp('~@(\\\\w+)');

TextSpan _rich(Map<String, InlineSpan> map, String rawText) {
  final all = _richReg.allMatches(rawText).toList();
  final list = <InlineSpan>[];
  var start = 0;
  for (var m in all) {
    final mS = m.start;
    if (mS > start) {
      list.add(TextSpan(text: rawText.substring(start, mS)));
    }
    if (map[m[1]] case var span?) {
      list.add(span);
    }
    start = m.end;
  }

  if (rawText.length > start) {
    list.add(TextSpan(text: rawText.substring(start)));
  }

  return TextSpan(children: list);
}

typedef Tr = StrRes;

class StrRes {
  StrRes._();

  static String get welcome => 'welcome'.tr;

  static String get phoneNumber => 'phoneNumber'.tr;

  static String get plsEnterPhoneNumber => 'plsEnterPhoneNumber'.tr;

  static String get plsInputAccount => 'plzInputAccount'.tr;

  static String get plzInputEmail => 'plzInputEmail'.tr;

  static String get samePassword => "samePassword".tr;

  static String get updatePasswordSuccess => "updatePasswordSuccess".tr;

  static String get noNeedReport => "noNeedReport".tr;

  static String get uploadLog => "uploadLog".tr;
  static String get uploadLogSuccess => "uploadLogSuccess".tr;

  static String get luckyMoneyGrab => "luckyMoneyGrab".tr;
  static String get regularRedEnvelope => "regularRedEnvelope".tr;
  static String get exclusiveRedPacket => "exclusiveRedPacket".tr;

  static String get passwordSetSuccessfully => "passwordSetSuccessfully".tr;

  static String get inputPassword => "inputPassword".tr;

  static String get password => 'password'.tr;

  static String get plsEnterPassword => 'plsEnterPassword'.tr;

  static String get account => 'account'.tr;

  static String get plsEnterAccount => 'plsEnterAccount'.tr;

  static String get forgetPassword => 'forgetPassword'.tr;

  static String get verificationCodeLogin => 'verificationCodeLogin'.tr;

  static String get login => 'login'.tr;

  static String get noAccountYet => 'noAccountYet'.tr;

  static String get loginNow => 'loginNow'.tr;

  static String get registerNow => 'registerNow'.tr;

  static String get lockPwdErrorHint => 'lockPwdErrorHint'.tr;

  static String get newUserRegister => 'newUserRegister'.tr;

  static String get verificationCode => 'verificationCode'.tr;

  static String get sendVerificationCode => 'sendVerificationCode'.tr;

  static String get resendVerificationCode => 'resendVerificationCode'.tr;

  static String get verificationCodeTimingReminder =>
      'verificationCodeTimingReminder'.tr;

  static String get defaultVerificationCode => 'defaultVerificationCode'.tr;

  static String get plsEnterVerificationCode => 'plsEnterVerificationCode'.tr;

  static String get invitationCode => 'invitationCode'.tr;

  static String get plsEnterInvitationCode => 'plsEnterInvitationCode'.tr;

  static String get optional => 'optional'.tr;

  static String get nextStep => 'nextStep'.tr;

  static String get plsEnterRightPhone => 'plsEnterRightPhone'.tr;

  static String get enterVerificationCode => 'enterVerificationCode'.tr;

  static String get setPassword => 'setPassword'.tr;

  static String get plsConfirmPasswordAgain => 'plsConfirmPasswordAgain'.tr;

  static String get confirmPassword => 'confirmPassword'.tr;

  static String get wrongPasswordFormat => 'wrongPasswordFormat'.tr;

  static String get plsCompleteInfo => 'plsCompleteInfo'.tr;

  static String get plsEnterYourNickname => 'plsEnterYourNickname'.tr;

  static String get setInfo => 'setInfo'.tr;

  static String get loginPwdFormat => 'loginPwdFormat'.tr;

  static String get fundPwdFormat => 'fundPwdFormat'.tr;

  static String get passwordLogin => 'passwordLogin'.tr;

  static String get home => 'home'.tr;

  static String get contacts => 'contacts'.tr;

  static String get workbench => 'workbench'.tr;

  static String get mine => 'mine'.tr;

  static String get draftText => 'draftText'.tr;

  static String get everyone => 'everyone'.tr;

  static String get you => 'you'.tr;

  static String get groupAc => 'groupAc'.tr;

  static String get createGroupNtf => 'createGroupNtf'.tr;

  static String get editGroupInfoNtf => 'editGroupInfoNtf'.tr;

  static String get quitGroupNtf => 'quitGroupNtf'.tr;

  static String get invitedJoinGroupNtf => 'invitedJoinGroupNtf'.tr;

  static String get kickedGroupNtf => 'kickedGroupNtf'.tr;

  static String get joinGroupNtf => 'joinGroupNtf'.tr;

  static String get dismissGroupNtf => 'dismissGroupNtf'.tr;

  static String get transferredGroupNtf => 'transferredGroupNtf'.tr;

  static String get muteMemberNtf => 'muteMemberNtf'.tr;

  static String get muteCancelMemberNtf => 'muteCancelMemberNtf'.tr;

  static String get muteGroupNtf => 'muteGroupNtf'.tr;

  static String get muteCancelGroupNtf => 'muteCancelGroupNtf'.tr;

  static String get friendAddedNtf => 'friendAddedNtf'.tr;

  static String get openPrivateChatNtf => 'openPrivateChatNtf'.tr;

  static String get closePrivateChatNtf => 'closePrivateChatNtf'.tr;

  static String get memberInfoChangedNtf => 'memberInfoChangedNtf'.tr;

  static String get unsupportedMessage => 'unsupportedMessage'.tr;

  static String get picture => 'picture'.tr;

  static String get video => 'video'.tr;

  static String get videoLoadingFailed => 'video_loading_failed'.tr;

  static String get videoInitTimeout => 'video_init_timeout'.tr;

  static String get videoInitFailed => 'video_init_failed'.tr;

  static String get voice => 'voice'.tr;

  static String get location => 'location'.tr;

  static String get file => 'file'.tr;

  static String get carte => 'carte'.tr;

  static String get emoji => 'emoji'.tr;

  static String get chatRecord => 'chatRecord'.tr;

  static String get revokeMsg => 'revokeMsg'.tr;

  static String get aRevokeBMsg => 'aRevokeBMsg'.tr;

  static String get blockedByFriendHint => 'blockedByFriendHint'.tr;

  static String get deletedByFriendHint => 'deletedByFriendHint'.tr;

  static String get sendFriendVerification => 'sendFriendVerification'.tr;

  static String get removedFromGroupHint => 'removedFromGroupHint'.tr;

  static String get groupDisbanded => 'groupDisbanded'.tr;

  static String get search => 'search'.tr;

  static String get synchronizing => 'synchronizing'.tr;

  static String get syncFailed => 'syncFailed'.tr;

  static String get connecting => 'connecting'.tr;

  static String get connectionFailed => 'connectionFailed'.tr;

  static String get top => 'top'.tr;

  static String get cancelTop => 'cancelTop'.tr;

  static String get markHasRead => 'markHasRead'.tr;

  static String get delete => 'delete'.tr;

  static String get nPieces => 'nPieces'.tr;

  static String get online => 'online'.tr;

  static String get offline => 'offline'.tr;

  static String get phoneOnline => 'phoneOnline'.tr;

  static String get pcOnline => 'pcOnline'.tr;

  static String get webOnline => 'webOnline'.tr;

  static String get webMiniOnline => 'webMiniOnline'.tr;

  static String get upgradeFind => 'upgradeFind'.tr;

  static String get upgradeVersion => 'upgradeVersion'.tr;

  static String get upgradeDescription => 'upgradeDescription'.tr;

  static String get upgradeIgnore => 'upgradeIgnore'.tr;

  static String get upgradeLater => 'upgradeLater'.tr;

  static String get upgradeNow => 'upgradeNow'.tr;

  static String get inviteYouCall => 'inviteYouCall'.tr;

  static String get rejectCall => 'rejectCall'.tr;

  static String get acceptCall => 'acceptCall'.tr;

  static String get callVoice => 'callVoice'.tr;

  static String get callVideo => 'callVideo'.tr;

  static String get sentSuccessfully => 'sentSuccessfully'.tr;

  static String get copySuccessfully => 'copySuccessfully'.tr;

  static String get day => 'day'.tr;

  static String get hour => 'hour'.tr;

  static String get hours => 'hours'.tr;

  static String get minute => 'minute'.tr;

  static String get seconds => 'seconds'.tr;

  static String get cancel => 'cancel'.tr;

  static String get determine => 'determine'.tr;

  static String get toolboxAlbum => 'toolboxAlbum'.tr;

  static String get toolboxCall => 'toolboxCall'.tr;

  static String get toolboxCamera => 'toolboxCamera'.tr;

  static String get toolboxCard => 'toolboxCard'.tr;

  static String get toolboxFile => 'toolboxFile'.tr;

  static String get toolboxLocation => 'toolboxLocation'.tr;

  static String get send => 'send'.tr;

  static String get holdTalk => 'holdTalk'.tr;

  static String get releaseToSend => 'releaseToSend'.tr;

  static String get releaseToSendSwipeUpToCancel =>
      'releaseToSendSwipeUpToCancel'.tr;

  static String get liftFingerToCancelSend => 'liftFingerToCancelSend'.tr;

  static String get callDuration => 'callDuration'.tr;

  static String get cancelled => 'cancelled'.tr;

  static String get cancelledByCaller => 'cancelledByCaller'.tr;

  static String get rejectedByCaller => 'rejectedByCaller'.tr;

  static String get callTimeout => 'callTimeout'.tr;

  static String get rejected => 'rejected'.tr;

  static String get networkAnomaly => 'networkAnomaly'.tr;

  static String get forwardMaxCountHint => 'forwardMaxCountHint'.tr;

  static String get typing => 'typing'.tr;

  static String get addSuccessfully => 'addSuccessfully'.tr;

  static String get addFailed => 'addFailed'.tr;

  static String get setSuccessfully => 'setSuccessfully'.tr;

  static String get callingBusy => 'callingBusy'.tr;

  static String get groupCallHint => 'groupCallHint'.tr;

  static String get joinIn => 'joinIn'.tr;

  static String get menuCopy => 'menuCopy'.tr;

  static String get menuDel => 'menuDel'.tr;

  static String get menuForward => 'menuForward'.tr;

  static String get menuReply => 'menuReply'.tr;

  static String get menuMulti => 'menuMulti'.tr;

  static String get menuRevoke => 'menuRevoke'.tr;

  static String get menuAdd => 'menuAdd'.tr;

  static String get nMessage => 'nMessage'.tr;

  static String get plsSelectLocation => 'plsSelectLocation'.tr;

  static String get groupAudioCallHint => 'groupAudioCallHint'.tr;

  static String get groupVideoCallHint => 'groupVideoCallHint'.tr;

  static String get reEdit => 'reEdit'.tr;

  static String get download => 'download'.tr;

  static String get playSpeed => 'playSpeed'.tr;

  static String get googleMap => 'googleMap'.tr;

  static String get appleMap => 'appleMap'.tr;

  static String get baiduMap => 'baiduMap'.tr;

  static String get amapMap => 'amapMap'.tr;

  static String get tencentMap => 'tencentMap'.tr;

  static String get offlineMeetingMessage => 'offlineMeetingMessage'.tr;

  static String get offlineMessage => 'offlineMessage'.tr;

  static String get offlineCallMessage => 'offlineCallMessage'.tr;

  static String get logoutHint => 'logoutHint'.tr;

  static String get accountCancelHint => 'accountCancelHint'.tr;

  static String get myInfo => 'myInfo'.tr;

  static String get myFund => 'myFund'.tr;

  static String get workingCircle => 'workingCircle'.tr;

  static String get accountSetup => 'accountSetup'.tr;

  static String get aboutUs => 'aboutUs'.tr;

  static String get logout => 'logout'.tr;

  static String get accountCancel => 'accountCancel'.tr;

  static String get qrcode => 'qrcode'.tr;

  static String get qrcodeHint => 'qrcodeHint'.tr;

  static String get favoriteFace => 'favoriteFace'.tr;

  static String get favoriteManage => 'favoriteManage'.tr;

  static String get favoriteCount => 'favoriteCount'.tr;

  static String get favoriteDel => 'favoriteDel'.tr;

  static String get hasRead => 'hasRead'.tr;

  static String get unread => 'unread'.tr;

  static String get nPersonUnRead => 'nPersonUnRead'.tr;

  static String get allRead => 'allRead'.tr;

  static String get messageRecipientList => 'messageRecipientList'.tr;

  static String get hasReadCount => 'hasReadCount'.tr;

  static String get unreadCount => 'unreadCount'.tr;

  static String get newFriend => 'newFriend'.tr;

  static String get newGroup => 'newGroup'.tr;

  static String get myFriend => 'myFriend'.tr;

  static String get myGroup => 'myGroup'.tr;

  static String get add => 'add'.tr;

  static String get scan => 'scan'.tr;

  static String get scanHint => 'scanHint'.tr;

  static String get addFriend => 'addFriend'.tr;

  static String get addFriendHint => 'addFriendHint'.tr;

  static String get createGroup => 'createGroup'.tr;

  static String get createGroupHint => 'createGroupHint'.tr;

  static String get addGroup => 'addGroup'.tr;

  static String get addGroupHint => 'addGroupHint'.tr;

  static String get searchIDAddFriend => 'searchIDAddFriend'.tr;

  static String get searchIDAddGroup => 'searchIDAddGroup'.tr;

  static String get searchIDIs => 'searchIDIs'.tr;

  static String get searchPhoneIs => 'searchPhoneIs'.tr;

  static String get searchEmailIs => 'searchEmailIs'.tr;

  static String get searchNicknameIs => 'searchNicknameIs'.tr;

  static String get searchGroupNicknameIs => 'searchGroupNicknameIs'.tr;

  static String get noFoundUser => 'noFoundUser'.tr;

  static String get noFoundGroup => 'noFoundGroup'.tr;

  static String get joinGroupMethod => 'joinGroupMethod'.tr;

  static String get joinGroupDate => 'joinGroupDate'.tr;

  static String get byInviteJoinGroup => 'byInviteJoinGroup'.tr;

  static String get byIDJoinGroup => 'byIDJoinGroup'.tr;

  static String get byQrcodeJoinGroup => 'byQrcodeJoinGroup'.tr;

  static String get groupID => 'groupID'.tr;

  static String get setAsAdmin => 'setAsAdmin'.tr;

  static String get setMute => 'setMute'.tr;

  static String get organizationInfo => 'organizationInfo'.tr;

  static String get organization => 'organization'.tr;

  static String get department => 'department'.tr;

  static String get position => 'position'.tr;

  static String get personalInfo => 'personalInfo'.tr;

  static String get audioAndVideoCall => 'audioAndVideoCall'.tr;

  static String get sendMessage => 'sendMessage'.tr;

  static String get viewDynamics => 'viewDynamics'.tr;

  static String get avatar => 'avatar'.tr;

  static String get name => 'name'.tr;

  static String get nickname => 'nickname'.tr;

  static String get gender => 'gender'.tr;

  static String get englishName => 'englishName'.tr;

  static String get birthDay => 'birthDay'.tr;

  static String get tel => 'tel'.tr;

  static String get mobile => 'mobile'.tr;

  static String get email => 'email'.tr;

  static String get fund => 'fund'.tr;

  static String get man => 'man'.tr;

  static String get woman => 'woman'.tr;

  static String get friendSetup => 'friendSetup'.tr;

  static String get setupRemark => 'setupRemark'.tr;

  static String get recommendToFriend => 'recommendToFriend'.tr;

  static String get addToBlacklist => 'addToBlacklist'.tr;

  static String get unfriend => 'unfriend'.tr;

  static String get areYouSureDelFriend => 'areYouSureDelFriend'.tr;

  static String get areYouSureAddBlacklist => 'areYouSureAddBlacklist'.tr;

  static String get remark => 'remark'.tr;

  static String get save => 'save'.tr;

  static String get saveSuccessfully => 'saveSuccessfully'.tr;

  static String get saveFailed => 'saveFailed'.tr;

  static String get groupVerification => 'groupVerification'.tr;

  static String get friendVerification => 'friendVerification'.tr;

  static String get sendEnterGroupApplication => 'sendEnterGroupApplication'.tr;

  static String get sendToBeFriendApplication => 'sendToBeFriendApplication'.tr;

  static String get sendSuccessfully => 'sendSuccessfully'.tr;

  static String get sendFailed => 'sendFailed'.tr;

  static String get canNotAddFriends => 'canNotAddFriends'.tr;

  static String get mutedAll => 'mutedAll'.tr;

  static String get tenMinutes => 'tenMinutes'.tr;

  static String get oneHour => 'oneHour'.tr;

  static String get twelveHours => 'twelveHours'.tr;

  static String get oneDay => 'oneDay'.tr;

  static String get custom => 'custom'.tr;

  static String get unmute => 'unmute'.tr;

  static String get youMuted => 'youMuted'.tr;

  static String get groupMuted => 'groupMuted'.tr;

  static String get notDisturbMode => 'notDisturbMode'.tr;

  static String get allowRing => 'allowRing'.tr;

  static String get allowVibrate => 'allowVibrate'.tr;

  static String get forbidAddMeToFriend => 'forbidAddMeToFriend'.tr;

  static String get blacklist => 'blacklist'.tr;

  static String get unlockSettings => 'unlockSettings'.tr;

  static String get changePassword => 'changePassword'.tr;

  static String get clearChatHistory => 'clearChatHistory'.tr;

  static String get confirmClearChatHistory => 'confirmClearChatHistory'.tr;

  static String get languageSetup => 'languageSetup'.tr;

  static String get language => 'language'.tr;

  static String get english => 'english'.tr;

  static String get chinese => 'chinese'.tr;

  static String get followSystem => 'followSystem'.tr;

  static String get blacklistEmpty => 'blacklistEmpty'.tr;

  static String get remove => 'remove'.tr;

  static String get fingerprint => 'fingerprint'.tr;

  static String get gesture => 'gesture'.tr;

  static String get biometrics => 'biometrics'.tr;

  static String get plsEnterPwd => 'plsEnterPwd'.tr;

  static String get plsEnterOldPwd => 'plsEnterOldPwd'.tr;

  static String get plsEnterNewPwd => 'plsEnterNewPwd'.tr;

  static String get plsConfirmNewPwd => 'plsConfirmNewPwd'.tr;

  static String get reset => 'reset'.tr;

  static String get oldPwd => 'oldPwd'.tr;

  static String get newPwd => 'newPwd'.tr;

  static String get confirmNewPwd => 'confirmNewPwd'.tr;

  static String get plsEnterConfirmPwd => 'plsEnterConfirmPwd'.tr;

  static String get twicePwdNoSame => 'twicePwdNoSame'.tr;

  static String get changedSuccessfully => 'changedSuccessfully'.tr;

  static String get checkNewVersion => 'checkNewVersion'.tr;

  static String get chatContent => 'chatContent'.tr;

  static String get topContacts => 'topContacts'.tr;

  static String get messageNotDisturb => 'messageNotDisturb'.tr;

  static String get messageNotDisturbHint => 'messageNotDisturbHint'.tr;

  static String get burnAfterReading => 'burnAfterReading'.tr;

  static String get timeSet => 'timeSet'.tr;

  static String get setChatBackground => 'setChatBackground'.tr;

  static String get fontSize => 'fontSize'.tr;

  static String get little => 'little'.tr;

  static String get standard => 'standard'.tr;

  static String get big => 'big'.tr;

  static String get thirtySeconds => 'thirtySeconds'.tr;

  static String get fiveMinutes => 'fiveMinutes'.tr;

  static String get clearAll => 'clearAll'.tr;

  static String get clearSuccessfully => 'clearSuccessfully'.tr;

  static String get groupChatSetup => 'groupChatSetup'.tr;

  static String get viewAllGroupMembers => 'viewAllGroupMembers'.tr;

  static String get groupManage => 'groupManage'.tr;

  static String get myGroupMemberNickname => 'myGroupMemberNickname'.tr;

  static String get topChat => 'topChat'.tr;

  static String get muteAllMember => 'muteAllMember'.tr;

  static String get exitGroup => 'exitGroup'.tr;

  static String get dismissGroup => 'dismissGroup'.tr;

  static String get dismissGroupHint => 'dismissGroupHint'.tr;

  static String get quitGroupHint => 'quitGroupHint'.tr;

  static String get joinGroupSet => 'joinGroupSet'.tr;

  static String get allowAnyoneJoinGroup => 'allowAnyoneJoinGroup'.tr;

  static String get inviteNotVerification => 'inviteNotVerification'.tr;

  static String get needVerification => 'needVerification'.tr;

  static String get addMember => 'addMember'.tr;

  static String get delMember => 'delMember'.tr;

  static String get groupOwner => 'groupOwner'.tr;

  static String get groupAdmin => 'groupAdmin'.tr;

  static String get notAllowSeeMemberProfile => 'notAllowSeeMemberProfile'.tr;

  static String get notAllAddMemberToBeFriend => 'notAllAddMemberToBeFriend'.tr;

  static String get transferGroupOwnerRight => 'transferGroupOwnerRight'.tr;

  static String get groupName => 'groupName'.tr;

  static String get groupAcPermissionTips => 'groupAcPermissionTips'.tr;

  static String get plsEnterGroupAc => 'plsEnterGroupAc'.tr;

  static String get edit => 'edit'.tr;

  static String get publish => 'publish'.tr;

  static String get groupMember => 'groupMember'.tr;

  static String get selectedPeopleCount => 'selectedPeopleCount'.tr;

  static String get confirmSelectedPeople => 'confirmSelectedPeople'.tr;

  static String get confirm => 'confirm'.tr;

  static String get confirmTransferGroupToUser =>
      'confirmTransferGroupToUser'.tr;

  static String get removeGroupMember => 'removeGroupMember'.tr;

  static String get searchNotResult => 'searchNotResult'.tr;

  static String get groupQrcode => 'groupQrcode'.tr;

  static String get groupQrcodeHint => 'groupQrcodeHint'.tr;

  static String get approved => 'approved'.tr;

  static String get accept => 'accept'.tr;

  static String get reject => 'reject'.tr;

  static String get waitingForVerification => 'waitingForVerification'.tr;

  static String get rejectSuccessfully => 'rejectSuccessfully'.tr;

  static String get rejectFailed => 'rejectFailed'.tr;

  static String get applyJoin => 'applyJoin'.tr;

  static String get enterGroup => 'enterGroup'.tr;

  static String get applyReason => 'applyReason'.tr;

  static String get invite => 'invite'.tr;

  static String get sourceFrom => 'sourceFrom'.tr;

  static String get byMemberInvite => 'byMemberInvite'.tr;

  static String get bySearch => 'bySearch'.tr;

  static String get byScanQrcode => 'byScanQrcode'.tr;

  static String get iCreatedGroup => 'iCreatedGroup'.tr;

  static String get iJoinedGroup => 'iJoinedGroup'.tr;

  static String get nPerson => 'nPerson'.tr;

  static String get searchNotFound => 'searchNotFound'.tr;

  static String get organizationStructure => 'organizationStructure'.tr;

  static String get recentConversations => 'recentConversations'.tr;

  static String get selectAll => 'selectAll'.tr;

  static String get plsEnterGroupNameHint => 'plsEnterGroupNameHint'.tr;

  static String get completeCreation => 'completeCreation'.tr;

  static String get sendCarteConfirmHint => 'sendCarteConfirmHint'.tr;

  static String get sentSeparatelyTo => 'sentSeparatelyTo'.tr;

  static String get sentTo => 'sentTo'.tr;

  static String get leaveMessage => 'leaveMessage'.tr;

  static String get mergeForwardHint => 'mergeForwardHint'.tr;

  static String get mergeForward => 'mergeForward'.tr;

  static String get quicklyFindChatHistory => 'quicklyFindChatHistory'.tr;

  static String get notFoundChatHistory => 'notFoundChatHistory'.tr;

  static String get globalSearchAll => 'globalSearchAll'.tr;

  static String get globalSearchContacts => 'globalSearchContacts'.tr;

  static String get globalSearchGroup => 'globalSearchGroup'.tr;

  static String get globalSearchChatHistory => 'globalSearchChatHistory'.tr;

  static String get globalSearchChatFile => 'globalSearchChatFile'.tr;

  static String get relatedChatHistory => 'relatedChatHistory'.tr;

  static String get seeMoreRelatedContacts => 'seeMoreRelatedContacts'.tr;

  static String get seeMoreRelatedGroup => 'seeMoreRelatedGroup'.tr;

  static String get seeMoreRelatedChatHistory => 'seeMoreRelatedChatHistory'.tr;

  static String get seeMoreRelatedFile => 'seeMoreRelatedFile'.tr;

  static String get publishPicture => 'publishPicture'.tr;

  static String get publishVideo => 'publishVideo'.tr;

  static String get mentioned => 'mentioned'.tr;

  static String get comment => 'comment'.tr;

  static String get like => 'like'.tr;

  static String get reply => 'reply'.tr;

  static String get rollUp => 'rollUp'.tr;

  static String get fullText => 'fullText'.tr;

  static String get selectAssetsFromCamera => 'selectAssetsFromCamera'.tr;

  static String get selectAssetsFromAlbum => 'selectAssetsFromAlbum'.tr;

  static String get whoCanWatch => 'whoCanWatch'.tr;

  static String get remindWhoToWatch => 'remindWhoToWatch'.tr;

  static String get public => 'public'.tr;

  static String get everyoneCanSee => 'everyoneCanSee'.tr;

  static String get partiallyVisible => 'partiallyVisible'.tr;

  static String get visibleToTheSelected => 'visibleToTheSelected'.tr;

  static String get partiallyInvisible => 'partiallyInvisible'.tr;

  static String get invisibleToTheSelected => 'invisibleToTheSelected'.tr;

  static String get private => 'private'.tr;

  static String get onlyVisibleToMe => 'onlyVisibleToMe'.tr;

  static String get selectVideoLimit => 'selectVideoLimit'.tr;

  static String get selectContactsLimit => 'selectContactsLimit'.tr;

  static String get message => 'message'.tr;

  static String get commentedYou => 'commentedYou'.tr;

  static String get likedYou => 'likedYou'.tr;

  static String get mentionedYou => 'mentionedYou'.tr;

  static String get replied => 'replied'.tr;

  static String get detail => 'detail'.tr;

  static String get totalNPicture => 'totalNPicture'.tr;

  static String get noDynamic => 'noDynamic'.tr;

  static String get callRecords => 'callRecords'.tr;

  static String get allCall => 'allCall'.tr;

  static String get missedCall => 'missedCall'.tr;

  static String get incomingCall => 'incomingCall'.tr;

  static String get outgoingCall => 'outgoingCall'.tr;

  static String get microphone => 'microphone'.tr;

  static String get speaker => 'speaker'.tr;

  static String get hangUp => 'hangUp'.tr;

  static String get pickUp => 'pickUp'.tr;

  static String get waitingCallHint => 'waitingCallHint'.tr;

  static String get waitingVoiceCallHint => 'waitingVoiceCallHint'.tr;

  static String get invitedVoiceCallHint => 'invitedVoiceCallHint'.tr;

  static String get waitingVideoCallHint => 'waitingVideoCallHint'.tr;

  static String get invitedVideoCallHint => 'invitedVideoCallHint'.tr;

  static String get waitingToAnswer => 'waitingToAnswer'.tr;

  static String get invitedYouToCall => 'invitedYouToCall'.tr;

  static String get calling => 'calling'.tr;

  static String get nPeopleCalling => 'nPeopleCalling'.tr;

  static String get whoInvitedVoiceCallHint => 'whoInvitedVoiceCallHint'.tr;

  static String get whoInvitedVideoCallHint => 'whoInvitedVideoCallHint'.tr;

  static String get plsInputMeetingSubject => 'plsInputMeetingSubject'.tr;

  static String get meetingStartTime => 'meetingStartTime'.tr;

  static String get meetingDuration => 'meetingDuration'.tr;

  static String get enterMeeting => 'enterMeeting'.tr;

  static String get meetingNo => 'meetingNo'.tr;

  static String get yourMeetingName => 'yourMeetingName'.tr;

  static String get plsInputMeetingNo => 'plsInputMeetingNo'.tr;

  static String get plsInputYouMeetingName => 'plsInputYouMeetingName'.tr;

  static String get meetingSubjectIs => 'meetingSubjectIs'.tr;

  static String get meetingStartTimeIs => 'meetingStartTimeIs'.tr;

  static String get meetingDurationIs => 'meetingDurationIs'.tr;

  static String get meetingHostIs => 'meetingHostIs'.tr;

  static String get meetingNoIs => 'meetingNoIs'.tr;

  static String get meetingMessageClickHint => 'meetingMessageClickHint'.tr;

  static String get meetingMessage => 'meetingMessage'.tr;

  static String get giftMessage => 'giftMessage'.tr;

  static String get openMeeting => 'openMeeting'.tr;

  static String get didNotStart => 'didNotStart'.tr;

  static String get started => 'started'.tr;

  static String get meetingInitiatorIs => 'meetingInitiatorIs'.tr;

  static String get meetingDetail => 'meetingDetail'.tr;

  static String get meetingOrganizerIs => 'meetingOrganizerIs'.tr;

  static String get updateMeetingInfo => 'updateMeetingInfo'.tr;

  static String get cancelMeeting => 'cancelMeeting'.tr;

  static String get videoMeeting => 'videoMeeting'.tr;

  static String get joinMeeting => 'joinMeeting'.tr;

  static String get bookAMeeting => 'bookAMeeting'.tr;

  static String get quickMeeting => 'quickMeeting'.tr;

  static String get confirmTheChanges => 'confirmTheChanges'.tr;

  static String get invitesYouToVideoConference =>
      'invitesYouToVideoConference'.tr;

  static String get over => 'over'.tr;

  static String get meetingMute => 'meetingMute'.tr;

  static String get meetingUnmute => 'meetingUnmute'.tr;

  static String get meetingCloseVideo => 'meetingCloseVideo'.tr;

  static String get meetingOpenVideo => 'meetingOpenVideo'.tr;

  static String get meetingEndSharing => 'meetingEndSharing'.tr;

  static String get meetingShareScreen => 'meetingShareScreen'.tr;

  static String get meetingMembers => 'meetingMembers'.tr;

  static String get settings => 'settings'.tr;

  static String get leaveMeeting => 'leaveMeeting'.tr;

  static String get endMeeting => 'endMeeting'.tr;

  static String get leaveMeetingConfirmHint => 'leaveMeetingConfirmHint'.tr;

  static String get endMeetingConfirmHit => 'endMeetingConfirmHit'.tr;

  static String get meetingSettings => 'meetingSettings'.tr;

  static String get allowMembersOpenMic => 'allowMembersOpenMic'.tr;

  static String get allowMembersOpenVideo => 'allowMembersOpenVideo'.tr;

  static String get onlyHostShareScreen => 'onlyHostShareScreen'.tr;

  static String get onlyHostInviteMember => 'onlyHostInviteMember'.tr;

  static String get defaultMuteMembers => 'defaultMuteMembers'.tr;

  static String get pinThisMember => 'pinThisMember'.tr;

  static String get unpinThisMember => 'unpinThisMember'.tr;

  static String get allSeeHim => 'allSeeHim'.tr;

  static String get cancelAllSeeHim => 'cancelAllSeeHim'.tr;

  static String get muteAll => 'muteAll'.tr;

  static String get unmuteAll => 'unmuteAll'.tr;

  static String get members => 'members'.tr;

  static String get screenShare => 'screenShare'.tr;

  static String get screenShareHint => 'screenShareHint'.tr;

  static String get meetingClosedHint => 'meetingClosedHint'.tr;

  static String get meetingIsOver => 'meetingIsOver'.tr;

  static String get networkError => 'networkError'.tr;

  static String get operationTimeout => 'operationTimeout'.tr;

  static String get networkTimeout => 'networkTimeout'.tr;

  static String get logoutFailed => 'logoutFailed'.tr;

  static String get accountCancelFailed => 'accountCancelFailed'.tr;

  static String get shareSuccessfully => 'shareSuccessfully'.tr;

  static String get notFoundMinP => 'notFoundMinP'.tr;

  static String get notSendMessageNotInGroup => 'notSendMessageNotInGroup'.tr;

  static String get whoModifyGroupName => 'whoModifyGroupName'.tr;

  static String get accountWarn => 'accountWarn'.tr;

  static String get accountException => 'accountException'.tr;

  static String get tagGroup => 'tagGroup'.tr;

  static String get issueNotice => 'issueNotice'.tr;

  static String get createTagGroup => 'createTagGroup'.tr;

  static String get plsEnterTagGroupName => 'plsEnterTagGroupName'.tr;

  static String get tagGroupMember => 'tagGroupMember'.tr;

  static String get completeEdit => 'completeEdit'.tr;

  static String get emptyTagGroup => 'emptyTagGroup'.tr;

  static String get confirmDelTagGroupHint => 'confirmDelTagGroupHint'.tr;

  static String get editTagGroup => 'editTagGroup'.tr;

  static String get newBuild => 'newBuild'.tr;

  static String get receiveMember => 'receiveMember'.tr;

  static String get emptyNotification => 'emptyNotification'.tr;

  static String get notificationReceiver => 'notificationReceiver'.tr;

  static String get sendAnother => 'sendAnother'.tr;

  static String get confirmDelTagNotificationHint =>
      'confirmDelTagNotificationHint'.tr;

  static String get contentNotBlank => 'contentNotBlank'.tr;

  static String get plsEnterDescription => 'plsEnterDescription'.tr;

  static String get gifNotSupported => 'gifNotSupported'.tr;

  static String get lookOver => 'lookOver'.tr;

  static String get groupRequestHandled => 'groupRequestHandled'.tr;

  static String get burnAfterReadingDescription =>
      'burnAfterReadingDescription'.tr;

  static String get periodicallyDeleteMessage => 'periodicallyDeleteMessage'.tr;

  static String get periodicallyDeleteMessageDescription =>
      'periodicallyDeleteMessageDescription'.tr;

  static String get nDay => 'nDay'.tr;

  static String get nWeek => 'nWeek'.tr;

  static String get nMonth => 'nMonth'.tr;

  static String get talkTooShort => 'talkTooShort'.tr;

  static String get otherCallHandle => 'otherCallHandle'.tr;

  static String get callFail => 'callFail'.tr;

  static String get serviceAgreement => 'serviceAgreement'.tr;

  static String get privacyAgreement => 'privacyAgreement'.tr;

  static String get assetsPrivacyAgreement => 'assetsPrivacyAgreement'.tr;

  static String get assetsServiceAgreement => 'assetsServiceAgreement'.tr;

  static String get giftAdd => 'giftAdd'.tr;
  static String get giftOpen => 'giftOpen'.tr;
  static String get giftDetail => 'giftDetail'.tr;

  static String get googleLogin => 'googleLogin'.tr;
  static String get appleLogin => 'appleLogin'.tr;

  /// new
  static String get createAccount => "createAccount".tr;
  static String get haveAAccount => "haveAAccount".tr;
  static String get loginDesc => "loginDesc".tr;
  static String get qqLinkAccount => "qqLinkAccount".tr;
  static String get qqLinkAccountLoginDesc => "qqLinkAccountLoginDesc".tr;
  static String get accountHint => "accountHint".tr;
  static String get passwordHint => "passwordHint".tr;
  static String get startLogin => "startLogin".tr;
  static String get or => "or".tr;
  static String get offlineLogin => "offlineLogin".tr;
  static String get mywallet => "mywallet".tr;
  static String get wallet_settings => "wallet_settings".tr;
  static String get google_Authenticator => "google_Authenticator".tr;
  static String get bind_Google_Authenticator => "bind_Google_Authenticator".tr;
  static String get unbind_Google_Authenticator =>
      "unbind_Google_Authenticator".tr;

  static String get wallet => "wallet".tr;
  static String get no_Wallet_Available => "no_Wallet_Available".tr;
  static String get failed_to_Load_Wallet => "failed_to_Load_Wallet".tr;
  static String get unnamed_Wallet => "unnamed_Wallet".tr;
  static String get multi_Chain_Wallet => "multi_Chain_Wallet".tr;
  static String get Chain => "Chain".tr;
  static String get wallet_Switched => "wallet_Switched".tr;
  static String get failed_to_Switch_Wallet => "failed_to_Switch_Wallet".tr;
  static String get Select_a_Wallet_First => "Select_a_Wallet_First".tr;
  static String get just_Updated => "just_Updated".tr;
  static String get minutes_Ago_Update => "minutes_Ago_Update".tr;
  static String get hours_Ago_Update => "hours_Ago_Update".tr;
  static String get days_Ago_Update => "days_Ago_Update".tr;
  static String get weeks_Ago_Update => "weeks_Ago_Update".tr;
  static String get please_enter_wallet_name => "please_enter_wallet_name".tr;
  static String get verify_web3_wallet_password =>
      "verify_web3_wallet_password".tr;
  static String get please_enter_6_digit_password =>
      "please_enter_6_digit_password".tr;
  static String get password_verification_failed =>
      "password_verification_failed".tr;
  static String get create_success => "create_success".tr;
  static String get create_wallet_failed => "create_wallet_failed".tr;
  static String get create_multi_chain_wallet_failed =>
      "create_multi_chain_wallet_failed".tr;
  static String get recover_wallet => "recover_wallet".tr;
  static String get create_wallet => "create_wallet".tr;
  static String get wallet_name => "wallet_name".tr;
  static String get select_wallet_type => "select_wallet_type".tr;
  static String get receive => "receive".tr;
  static String get swap => "swap".tr;
  static String get earnings => "earnings".tr;
  static String get wallet_options => "wallet_options".tr;
  static String get create_new_wallet => "create_new_wallet".tr;
  static String get recover_wallet_with_mnemonic =>
      "recover_wallet_with_mnemonic".tr;
  static String get select_color => "select_color".tr;
  static String get select_icon => "select_icon".tr;
  static String get save_settings => "save_settings".tr;
  static String get delete_wallet => "delete_wallet".tr;
  static String get wallet_settings_saved => "wallet_settings_saved".tr;
  static String get confirm_delete_wallet => "confirm_delete_wallet".tr;
  static String get delete_wallet_warning => "delete_wallet_warning".tr;
  static String get delete_wallet_failed => "delete_wallet_failed".tr;
  static String get delete_multi_chain_wallet_requires_password =>
      "delete_multi_chain_wallet_requires_password".tr;
  static String get deleted => "deleted".tr;
  static String get backup => "backup".tr;
  static String get done => "done".tr;
  static String get password_management => "password_management".tr;
  static String get fund_password => "fund_password".tr;
  static String get address_book => "address_book".tr;
  static String get verify_wallet_password => "verify_wallet_password".tr;
  static String get enter_wallet_password_to_backup_mnemonic =>
      "enter_wallet_password_to_backup_mnemonic".tr;
  static String get wallet_backup_completed => "wallet_backup_completed".tr;
  static String get backup_method => "backup_method".tr;
  static String get export_mnemonic => "export_mnemonic".tr;
  static String get get_your_12_word_recovery_phrase =>
      "get_your_12_word_recovery_phrase".tr;
  static String get export_private_key => "export_private_key".tr;
  static String get export_wallet_private_key_warning =>
      "export_wallet_private_key_warning".tr;
  static String get enter_wallet_password_to_export_private_key =>
      "enter_wallet_password_to_export_private_key".tr;
  static String get mnemonic_or_private_key => "mnemonic_or_private_key".tr;
  static String get enter_mnemonic_or_private_key =>
      "enter_mnemonic_or_private_key".tr;
  static String get please_keep_safe_after_import =>
      "please_keep_safe_after_import".tr;
  static String get mnemonic_or_private_key_warning =>
      "mnemonic_or_private_key_warning".tr;
  static String get start_import => "start_import".tr;
  static String get scan_failed => "scan_failed".tr;
  static String get input_error => "input_error".tr;
  static String get multi_chain_wallet_import_success =>
      "multi_chain_wallet_import_success".tr;
  static String get multi_chain_wallet_import_failed =>
      "multi_chain_wallet_import_failed".tr;
  static String get multi_chain_wallet_create_success =>
      "multi_chain_wallet_create_success".tr;
  static String get multi_chain_wallet_create_failed =>
      "multi_chain_wallet_create_failed".tr;
  static String get group_chat_not_supported_yet =>
      "group_chat_not_supported_yet".tr;
  static String get instant_swap_success => "instant_swap_success".tr;
  static String get instant_swap_failed => "instant_swap_failed".tr;
  static String get exchange => "exchange".tr;
  static String get payment => "payment".tr;
  static String get received => "received".tr;
  static String get service_fee => "service_fee".tr;
  static String get amount_received => "amount_received".tr;
  static String get exchange_now => "exchange_now".tr;
  static String get select_token => "select_token".tr;
  static String get earn_feature_coming_soon => "earn_feature_coming_soon".tr;
  static String get please_enter_valid_exchange_amount =>
      "please_enter_valid_exchange_amount".tr;
  static String get insufficient_balance => "insufficient_balance".tr;
  static String get mnemonic_export_not_supported_for_private_key_wallet =>
      "mnemonic_export_not_supported_for_private_key_wallet".tr;
  static String get unable_to_get_mnemonic => "unable_to_get_mnemonic".tr;
  static String get incorrect_word_selected => "incorrect_word_selected".tr;
  static String get mnemonic => "mnemonic".tr;
  static String get mnemonic_copied_to_clipboard =>
      "mnemonic_copied_to_clipboard".tr;
  static String get copy_mnemonic => "copy_mnemonic".tr;
  static String get generate_qr_code => "generate_qr_code".tr;
  static String get go_back => "go_back".tr;
  static String get check_backup => "check_backup".tr;
  static String get mnemonic_qr_code => "mnemonic_qr_code".tr;
  static String get qr_code_security_warning => "qr_code_security_warning".tr;
  static String get qr_code_usage_warning => "qr_code_usage_warning".tr;
  static String get return_to_text_display => "return_to_text_display".tr;
  static String get write_down_backup => "write_down_backup".tr;
  static String get mnemonic_backup_instruction =>
      "mnemonic_backup_instruction".tr;
  static String get hold_to_reveal => "hold_to_reveal".tr;
  static String get mnemonic_security_tip => "mnemonic_security_tip".tr;
  static String get unable_to_export_wallet_private_key =>
      "unable_to_export_wallet_private_key".tr;
  static String get unable_to_get_wallet_private_key =>
      "unable_to_get_wallet_private_key".tr;
  static String get private_key => "private_key".tr;
  static String get private_key_warning => "private_key_warning".tr;
  static String get private_key_hidden => "private_key_hidden".tr;
  static String get holdToRevealPrivateKey => "holdToRevealPrivateKey".tr;
  static String get privateKeyStorageWarning => "privateKeyStorageWarning".tr;
  static String get privateKeyQrCode => "privateKeyQrCode".tr;
  static String get privateKeyCopiedToClipboard =>
      "privateKeyCopiedToClipboard".tr;
  static String get copyPrivateKey => "copyPrivateKey".tr;
  static String get whatIsMyFavoriteFood => "whatIsMyFavoriteFood".tr;
  static String get loadFailed => "loadFailed".tr;
  static String get passwordHintSetSuccess => "passwordHintSetSuccess".tr;
  static String get passwordHintQuestion => "passwordHintQuestion".tr;
  static String get passwordHintInstruction => "passwordHintInstruction".tr;
  static String get question => "question".tr;
  static String get editPasswordHintQuestion => "editPasswordHintQuestion".tr;
  static String get setPasswordHintQuestion => "setPasswordHintQuestion".tr;
  static String get hintQuestion => "hintQuestion".tr;
  static String get pleaseEnterHintQuestion => "pleaseEnterHintQuestion".tr;
  static String get exampleHintQuestion => "exampleHintQuestion".tr;
  static String get questionAnswer => "questionAnswer".tr;
  static String get exampleAnswer => "exampleAnswer".tr;
  static String get pleaseEnterQuestionAnswer => "pleaseEnterQuestionAnswer".tr;
  static String get currentWalletPassword => "currentWalletPassword".tr;
  static String get pleaseEnterCurrentPasswordForMultiChain =>
      "pleaseEnterCurrentPasswordForMultiChain".tr;
  static String get pleaseEnterCurrentPassword =>
      "pleaseEnterCurrentPassword".tr;
  static String get checkingLatestTransactionStatus =>
      "checkingLatestTransactionStatus".tr;
  static String get solanaNetwork => "solanaNetwork".tr;
  static String get transactionDetails => "transactionDetails".tr;
  static String get senderAddress => "senderAddress".tr;
  static String get receiverAddress => "receiverAddress".tr;
  static String get gasFee => "gasFee".tr;
  static String get transactionTime => "transactionTime".tr;
  static String get transactionStatus => "transactionStatus".tr;
  static String get transactionHash => "transactionHash".tr;
  static String get transactionAmount => "transactionAmount".tr;
  static String get transactionFee => "transactionFee".tr;
  static String get transactionType => "transactionType".tr;
  static String get transactionDirection => "transactionDirection".tr;
  static String get network => "network".tr;
  static String get viewMoreDetails => "viewMoreDetails".tr;
  static String get copied => "copied".tr;
  static String get autoRefreshingTransactionStatus =>
      "autoRefreshingTransactionStatus".tr;
  static String get unknownNetwork => "unknownNetwork".tr;
  static String get transactionBroadcastedAwaitingConfirmation =>
      "transactionBroadcastedAwaitingConfirmation".tr;
  static String get status => "status".tr;
  static String get transferOutSuccess => "transferOutSuccess".tr;
  static String get transferOutFailed => "transferOutFailed".tr;
  static String get packaging => "packaging".tr;
  static String get confirming => "confirming".tr;
  static String get signing => "signing".tr;
  static String get unableToOpenExternalBrowser =>
      "unableToOpenExternalBrowser".tr;
  static String get failedToOpenBrowser => "failedToOpenBrowser".tr;
  static String get linkCopiedToClipboard => "linkCopiedToClipboard".tr;
  static String get retry => "retry".tr;
  static String get dataLoadFailed => "dataLoadFailed".tr;
  static String get receivingAddress => "receivingAddress".tr;
  static String get enterOrPasteAddress => "enterOrPasteAddress".tr;
  static String get validReceivingAddress => "validReceivingAddress".tr;
  static String get pleaseEnterValidReceivingAddress =>
      "pleaseEnterValidReceivingAddress".tr;
  static String get refreshAddressBookFailed => "refreshAddressBookFailed".tr;
  static String get noTransferRecords => "noTransferRecords".tr;
  static String get allContentCleared => "allContentCleared".tr;
  static String get pleaseEnterPrivateKey => "pleaseEnterPrivateKey".tr;
  static String get pastedFromClipboard => "pastedFromClipboard".tr;
  static String get pasteFailed => "pasteFailed".tr;
  static String get scanSuccess => "scanSuccess".tr;
  static String get scanFailed => "scanFailed".tr;
  static String get privateKeyDescription => "privateKeyDescription".tr;
  static String get mnemonicDescription => "mnemonicDescription".tr;
  static String get gotIt => "gotIt".tr;
  static String get pleaseEnterMnemonic => "pleaseEnterMnemonic".tr;
  static String get mnemonicMustBe12Words => "mnemonicMustBe12Words".tr;
  static String get invalidMnemonic => "invalidMnemonic".tr;
  static String get invalidPrivateKeyFormat => "invalidPrivateKeyFormat".tr;
  static String get multiChainWallet => "multiChainWallet".tr;
  static String get restoreSuccess => "restoreSuccess".tr;
  static String get restoreFailed => "restoreFailed".tr;
  static String get googleLoginFailed => "googleLoginFailed".tr;
  static String get googleAuthorizationFailed => "googleAuthorizationFailed".tr;
  static String get googleLoginHidden => "googleLoginHidden".tr;
  static String get appleLoginHidden => "appleLoginHidden".tr;
  static String get backupWallet => "backupWallet".tr;
  static String get backupAlready => "backupAlready".tr;
  static String get backupNot => "backupNot".tr;
  static String get walletBackupCompleted => "walletBackupCompleted".tr;
  static String get deleteWalletWarning => "deleteWalletWarning".tr;
  static String get enterWeb3WalletPassword => "enterWeb3WalletPassword".tr;
  static String get web3WalletPasswordIncorrect =>
      "web3WalletPasswordIncorrect".tr;
  static String get verificationFailed => "verificationFailed".tr;
  static String get addWallet => "addWallet".tr;
  static String get generateWalletFailed => "generateWalletFailed".tr;
  static String get newWalletGeneratedAndSaved =>
      "newWalletGeneratedAndSaved".tr;
  static String get noPermissionToView => "noPermissionToView".tr;
  static String get noPermissionToRecallMessage =>
      "noPermissionToRecallMessage".tr;
  static String get pleaseSetPaymentPasswordFirst =>
      "pleaseSetPaymentPasswordFirst".tr;
  static String get cannotSelectYourself => "cannotSelectYourself".tr;
  static String get confirmationCount => "confirmationCount".tr;
  static String get queryTransactionStatusFailed =>
      "queryTransactionStatusFailed".tr;
  static String get copiedToClipboard => "copiedToClipboard".tr;
  static String get addCustomNode => "addCustomNode".tr;
  static String get pleaseEnterYourAccount => "pleaseEnterYourAccount".tr;
  static String get initializationFailed => "initializationFailed".tr;
  static String get loadAddressBookFailed => "loadAddressBookFailed".tr;
  static String get deleteSuccess => "deleteSuccess".tr;
  static String get deleteAddressFailed => "deleteAddressFailed".tr;
  static String get noSavedAddresses => "noSavedAddresses".tr;
  static String get addAddress => "addAddress".tr;
  static String get addressCopied => "addressCopied".tr;

  // 业务类型相关
  static String get businessTypeAll => "businessTypeAll".tr;
  static String get businessTypeWithdraw => "businessTypeWithdraw".tr;
  static String get businessTypeDeposit => "businessTypeDeposit".tr;
  static String get businessTypeTransferIn => "businessTypeTransferIn".tr;
  static String get businessTypeTransferOut => "businessTypeTransferOut".tr;

  // 账单相关
  static String get selectBusinessType => "selectBusinessType".tr;
  static String get selectCoin => "selectCoin".tr;
  static String get to => "to".tr;
  static String get depositNetwork => "depositNetwork".tr;
  static String get depositMethod => "depositMethod".tr;
  static String get riskLevel => "riskLevel".tr;
  static String get depositType => "depositType".tr;
  static String get chainDeposit => "chainDeposit".tr;
  static String get internalDeposit => "internalDeposit".tr;
  static String get low => "low".tr;
  static String get medium => "medium".tr;
  static String get high => "high".tr;

  // 钱包创建相关
  static String get creating_multi_chain_wallet =>
      "creating_multi_chain_wallet".tr;
  static String get creating_wallet => "creating_wallet".tr;
  static String get generating_wallet_keys => "generating_wallet_keys".tr;

  // 钱包错误消息
  static String get created_wallet_list_empty => "created_wallet_list_empty".tr;
  static String get unable_to_get_new_wallet_info =>
      "unable_to_get_new_wallet_info".tr;
  static String get unable_to_get_new_wallet_address =>
      "unable_to_get_new_wallet_address".tr;

  // 钱包操作相关
  static String get word => "word".tr;
  static String get restoring_multi_chain_wallet =>
      "restoring_multi_chain_wallet".tr;
  static String get restoring_wallet => "restoring_wallet".tr;
  static String get verifying_and_importing_wallet_data =>
      "verifying_and_importing_wallet_data".tr;
  static String get supported_chains_description =>
      "supported_chains_description".tr;
  static String get enter_12_words_to_restore_wallet =>
      "enter_12_words_to_restore_wallet".tr;
  static String get enter_private_key_to_restore_wallet =>
      "enter_private_key_to_restore_wallet".tr;
  static String get private_key_security_warning =>
      "private_key_security_warning".tr;
  static String get mnemonic_security_description =>
      "mnemonic_security_description".tr;
  static String get private_key_security_description =>
      "private_key_security_description".tr;
  static String get confirm_delete_wallet_message =>
      "confirm_delete_wallet_message".tr;
  static String get delete_single_chain_wallet_requires_password =>
      "delete_single_chain_wallet_requires_password".tr;
  static String get restored_wallet_list_empty =>
      "restored_wallet_list_empty".tr;
  static String get restore_multi_chain_wallet_failed =>
      "restore_multi_chain_wallet_failed".tr;
  static String get restore_single_chain_wallet_failed =>
      "restore_single_chain_wallet_failed".tr;
  static String get unable_to_get_restored_wallet_info =>
      "unable_to_get_restored_wallet_info".tr;
  static String get unable_to_get_restored_wallet_address =>
      "unable_to_get_restored_wallet_address".tr;

  // 地址簿相关
  static String get edit_address => "edit_address".tr;
  static String get copy_address => "copy_address".tr;
  static String get delete_address => "delete_address".tr;
  static String get confirm_delete_address => "confirm_delete_address".tr;

  // 交易状态相关
  static String get signing_status => "signing_status".tr;
  static String get confirming_status => "confirming_status".tr;
  static String get packaging_status => "packaging_status".tr;
  static String get transfer_out_success_status =>
      "transfer_out_success_status".tr;
  static String get transfer_out_failed_status =>
      "transfer_out_failed_status".tr;

  // 钱包密码相关
  static String get secure_wallet => "secure_wallet".tr;
  static String get please_enter_web3_wallet_old_password =>
      "please_enter_web3_wallet_old_password".tr;
  static String get please_enter_new_password => "please_enter_new_password".tr;
  static String get please_confirm_new_password =>
      "please_confirm_new_password".tr;
  static String get password_error_please_retry =>
      "password_error_please_retry".tr;
  static String get setup_success => "setup_success".tr;
  static String get password_change_failed_please_retry =>
      "password_change_failed_please_retry".tr;

  // 钱包名称相关
  static String get modify_wallet_name => "modify_wallet_name".tr;

  // 导出私钥相关
  static String get private_key_export_failed => "private_key_export_failed".tr;
  static String get temporarily_not_support_export_private_key =>
      "temporarily_not_support_export_private_key".tr;
  static String get please_contact_developer => "please_contact_developer".tr;

  // 个人中心相关
  static String get personal_center => "personal_center".tr;
  static String get my_wallet => "my_wallet".tr;
  static String get help => "help".tr;
  static String get currency => "currency".tr;
  static String get web3 => "web3".tr;

  // 二维码扫描相关
  static String get scanQRCode => "scanQRCode".tr;
  static String get placeQRCodeInFrameToScan => "placeQRCodeInFrameToScan".tr;

  // 钱包备份验证相关
  static String get whatIsTheNthWordInYourMnemonic =>
      "whatIsTheNthWordInYourMnemonic".tr;
  static String get clear => "clear".tr;

  // 钱包提供者相关错误消息
  static String get walletProviderLoadWalletListFailed =>
      "walletProviderLoadWalletListFailed".tr;
  static String get walletNotFoundAddress => "walletNotFoundAddress".tr;
  static String get addIdentityWalletToList => "addIdentityWalletToList".tr;
  static String get loadFromIdentityWalletServiceFailed =>
      "loadFromIdentityWalletServiceFailed".tr;
  static String get processChainDataFailed => "processChainDataFailed".tr;
  static String get multiChainConcurrentQueryError =>
      "multiChainConcurrentQueryError".tr;
  static String get refreshIdentityWalletMultiChainDataFailed =>
      "refreshIdentityWalletMultiChainDataFailed".tr;
  static String get concurrentQueryError => "concurrentQueryError".tr;
  static String get refreshSingleChainWalletDataFailed =>
      "refreshSingleChainWalletDataFailed".tr;
  static String get noWalletSelected => "noWalletSelected".tr;
  static String get changeWalletPasswordFailed =>
      "changeWalletPasswordFailed".tr;
  static String get createWalletFailed => "createWalletFailed".tr;
  static String get convertWalletFailed => "convertWalletFailed".tr;
  static String get selectWalletFailed => "selectWalletFailed".tr;
  static String get walletNotFoundById => "walletNotFoundById".tr;
  static String get setSelectedWalletFailed => "setSelectedWalletFailed".tr;
  static String get loadWalletFromCacheFailed => "loadWalletFromCacheFailed".tr;
  static String get saveWalletAddressToCacheFailed =>
      "saveWalletAddressToCacheFailed".tr;
  static String get selectedWalletAddressNotMatch =>
      "selectedWalletAddressNotMatch".tr;
  static String get updateWalletBackupStatusFailed =>
      "updateWalletBackupStatusFailed".tr;
  static String get updateWalletBackupStatusInStorageFailed =>
      "updateWalletBackupStatusInStorageFailed".tr;
  static String get saveWalletListToStorageFailed =>
      "saveWalletListToStorageFailed".tr;
  static String get updateSingleChainWalletBackupStatus =>
      "updateSingleChainWalletBackupStatus".tr;
  static String get updateSingleChainWalletBackupStatusFailed =>
      "updateSingleChainWalletBackupStatusFailed".tr;
  static String get getIdentityWalletChainAddressesFailed =>
      "getIdentityWalletChainAddressesFailed".tr;
  static String get createDefaultTokensForChainFailed =>
      "createDefaultTokensForChainFailed".tr;
  static String get batchGetTokenPricesFailed => "batchGetTokenPricesFailed".tr;
  static String get getSingleChainTokenPricesFailed =>
      "getSingleChainTokenPricesFailed".tr;
  static String get saveWalletListFailed => 'saveWalletListFailed'.tr;
  static String get addWalletToListFailed => 'addWalletToListFailed'.tr;
  static String get generateSingleChainWalletFromMnemonicFailed =>
      'generateSingleChainWalletFromMnemonicFailed'.tr;
  static String get walletCreateFailed => 'walletCreateFailed'.tr;
  static String get privateKeyEmpty => 'privateKeyEmpty'.tr;
  static String get invalidTronPrivateKeyFormat =>
      'invalidTronPrivateKeyFormat'.tr;
  static String get invalidBitcoinPrivateKeyFormat =>
      'invalidBitcoinPrivateKeyFormat'.tr;
  static String get generateSolanaWalletFailed =>
      'generateSolanaWalletFailed'.tr;
  static String get unsupportedChainType => 'unsupportedChainType'.tr;

  // 地址管理相关
  static String get pleaseCompleteAllInformation =>
      "pleaseCompleteAllInformation".tr;
  static String get detectingChainTypePleaseWait =>
      "detectingChainTypePleaseWait".tr;
  static String get unableToDetectChainType => "unableToDetectChainType".tr;
  static String get addressUpdated => "addressUpdated".tr;
  static String get addressAdded => "addressAdded".tr;
  static String get addressAlreadyExists => "addressAlreadyExists".tr;
  static String get updateAddressFailed => "updateAddressFailed".tr;
  static String get saveAddressFailed => "saveAddressFailed".tr;
  static String get editAddress => "editAddress".tr;
  static String get addressName => "addressName".tr;
  static String get enterAddressName => "enterAddressName".tr;
  static String get enterAddress => "enterAddress".tr;
  static String get detectingChainType => "detectingChainType".tr;
  static String get unableToDetectChainTypePleaseConfirm =>
      "unableToDetectChainTypePleaseConfirm".tr;
  static String get update => "update".tr;

  // 接收地址相关
  static String get getYourSymbolAddress => "getYourSymbolAddress".tr;
  static String get getYourSymbolAddressOnChain =>
      "getYourSymbolAddressOnChain".tr;
  static String get receiveSymbolOnChain => "receiveSymbolOnChain".tr;

  // 费用估算相关
  static String get estimateETHGasFeeFailed => "estimateETHGasFeeFailed".tr;
  static String get estimateBNBGasFeeFailed => "estimateBNBGasFeeFailed".tr;
  static String get estimateSolanaFeeFailed => "estimateSolanaFeeFailed".tr;
  static String get estimateBitcoinFeeFailed => "estimateBitcoinFeeFailed".tr;

  // 交易相关异常消息
  static String get tronPrivateKeyFromMnemonicNotSupported =>
      "tronPrivateKeyFromMnemonicNotSupported".tr;
  static String get invalidTronAddress => "invalidTronAddress".tr;
  static String get tronAddressEncodingFailed => "tronAddressEncodingFailed".tr;
  static String get energyConsumptionZeroCannotEstimateFee =>
      "energyConsumptionZeroCannotEstimateFee".tr;
  static String get simulationTransactionFailed =>
      "simulationTransactionFailed".tr;
  static String get invalidTronAddressFormat => "invalidTronAddressFormat".tr;
  static String get unableToGetBitcoinNetworkFee =>
      "unableToGetBitcoinNetworkFee".tr;
  static String get privateKeyLengthInsufficient =>
      "privateKeyLengthInsufficient".tr;
  static String get privateKeyLengthInsufficientDetail =>
      "privateKeyLengthInsufficientDetail".tr;

  // 交易状态描述
  static String get transactionConfirmedOnChain =>
      "transactionConfirmedOnChain".tr;
  static String get transactionExecutionFailed =>
      "transactionExecutionFailed".tr;
  static String get transactionPackagedWaitingConfirmation =>
      "transactionPackagedWaitingConfirmation".tr;
  static String get transactionConfirming => "transactionConfirming".tr;
  static String get errorDetails => "errorDetails".tr;
  static String get pleaseCheckBlockExplorer => "pleaseCheckBlockExplorer".tr;
  static String get blockNumber => "blockNumber".tr;
  static String get superNodeConfirmed => "superNodeConfirmed".tr;

  // RPC相关错误
  static String get bscRpcRequestFailed => "bscRpcRequestFailed".tr;
  static String get bscRpcCallFailed => "bscRpcCallFailed".tr;
  static String get rpcRequestFailed => "rpcRequestFailed".tr;
  static String get rpcCallFailed => "rpcCallFailed".tr;
  static String get bscScanWebParsingFailed => "bscScanWebParsingFailed".tr;
  static String get bscScanApiError => "bscScanApiError".tr;
  static String get openExternalBrowserFailed => "openExternalBrowserFailed".tr;
  static String get shareLinkFailed => "shareLinkFailed".tr;
  static String get webViewError => "webViewError".tr;

  // 以太坊服务相关
  static String get getNativeTokenBalanceFailed =>
      "getNativeTokenBalanceFailed".tr;
  static String get getTokenBalanceFailed => "getTokenBalanceFailed".tr;
  static String get estimateGasFeeFailed => "estimateGasFeeFailed".tr;
  static String get unableToGetGasPrice => "unableToGetGasPrice".tr;
  static String get getGasPriceFromApiFailed => "getGasPriceFromApiFailed".tr;
  static String get apiError => "apiError".tr;
  static String get invalidGasEstimationResult =>
      "invalidGasEstimationResult".tr;
  static String get estimateGasUsageFromApiFailed =>
      "estimateGasUsageFromApiFailed".tr;

  // 地址簿服务相关
  static String get getAddressListFailed => "getAddressListFailed".tr;
  static String get addAddressFailed => "addAddressFailed".tr;

  // 身份钱包服务相关
  static String get saveIdentityWalletsFailed => "saveIdentityWalletsFailed".tr;
  static String get preparingToSaveIdentityWallets =>
      "preparingToSaveIdentityWallets".tr;
  static String get savingIdentityWallet => "savingIdentityWallet".tr;
  static String get identityWalletsDataSavedToSecureStorage =>
      "identityWalletsDataSavedToSecureStorage".tr;
  static String get identityWalletsDataAlsoSavedToOldStorage =>
      "identityWalletsDataAlsoSavedToOldStorage".tr;
  static String get saveToOldStorageFailed => "saveToOldStorageFailed".tr;
  static String get tryingToGetWalletListFromWalletSecurityService =>
      "tryingToGetWalletListFromWalletSecurityService".tr;
  static String get foundWalletsFromWalletSecurityService =>
      "foundWalletsFromWalletSecurityService".tr;
  static String get successfullyReadAndFilteredIdentityWallets =>
      "successfullyReadAndFilteredIdentityWallets".tr;
  static String get identityWallet => "identityWallet".tr;
  static String get tryingToReadWalletListFromOldStorage =>
      "tryingToReadWalletListFromOldStorage".tr;
  static String get noStoredWalletDataFound => "noStoredWalletDataFound".tr;
  static String get foundStoredWalletData => "foundStoredWalletData".tr;
  static String get decodedWalletCount => "decodedWalletCount".tr;

  // 钱包安全服务相关翻译键
  static String get storeEncryptedMnemonicFailed =>
      "storeEncryptedMnemonicFailed".tr;
  static String get storedWalletCredentialsNotFound =>
      "storedWalletCredentialsNotFound".tr;
  static String get retrieveMnemonicFailed => "retrieveMnemonicFailed".tr;
  static String get clearSpecificWalletDataFailed =>
      "clearSpecificWalletDataFailed".tr;
  static String get unableToGetWalletInfo => "unableToGetWalletInfo".tr;
  static String get changePasswordFailed => "changePasswordFailed".tr;
  static String get storeEncryptedPrivateKeyFailed =>
      "storeEncryptedPrivateKeyFailed".tr;
  static String get saveWalletToListFailed => "saveWalletToListFailed".tr;
  static String get retrievePrivateKeyFailed => "retrievePrivateKeyFailed".tr;
  static String get deriveTronPrivateKeyFailed =>
      "deriveTronPrivateKeyFailed".tr;
  static String get deriveEthereumPrivateKeyFailed =>
      "deriveEthereumPrivateKeyFailed".tr;
  static String get deriveSolanaPrivateKeyFailed =>
      "deriveSolanaPrivateKeyFailed".tr;
  static String get deriveBitcoinPrivateKeyFailed =>
      "deriveBitcoinPrivateKeyFailed".tr;
  static String get storePasswordHashFailed => "storePasswordHashFailed".tr;

  // Tron钱包服务相关翻译键
  static String get createTronWalletFailed => "createTronWalletFailed".tr;
  static String get importTronWalletFailed => "importTronWalletFailed".tr;
  static String get importTronPrivateKeyFailed =>
      "importTronPrivateKeyFailed".tr;
  static String get derivePrivateKeyFromMnemonicFailed =>
      "derivePrivateKeyFromMnemonicFailed".tr;
  static String get generateTronAddressFromPrivateKeyFailed =>
      "generateTronAddressFromPrivateKeyFailed".tr;
  static String get getPrivateKeyFailed => "getPrivateKeyFailed".tr;
  static String get getPublicKeyFailed => "getPublicKeyFailed".tr;
  static String get getMnemonicFailed => "getMnemonicFailed".tr;
  static String get testMnemonicFailed => "testMnemonicFailed".tr;

  // Tron服务相关翻译键
  static String get httpStatusCode => "httpStatusCode".tr;
  static String get responseContent => "responseContent".tr;
  static String get getTRXBalanceFailed => "getTRXBalanceFailed".tr;
  static String get maxRetriesExceeded => "maxRetriesExceeded".tr;
  static String get backupQueryMethodFailed => "backupQueryMethodFailed".tr;
  static String get getTokenListError => "getTokenListError".tr;

  // Tron能量服务相关翻译键
  static String get createTRXTransferTransactionFailed =>
      "createTRXTransferTransactionFailed".tr;
  static String get createUSDTTransferTransactionFailed =>
      "createUSDTTransferTransactionFailed".tr;
  static String get transactionDataEmpty => "transactionDataEmpty".tr;
  static String get broadcastTransactionFailed =>
      "broadcastTransactionFailed".tr;
  static String get privateKeyFormatError => "privateKeyFormatError".tr;
  static String get signatureCalculationFailed =>
      "signatureCalculationFailed".tr;
  static String get transactionDataFormatError =>
      "transactionDataFormatError".tr;
  static String get transactionSignatureFailed =>
      "transactionSignatureFailed".tr;
  static String get buildTransferParametersFailed =>
      "buildTransferParametersFailed".tr;
  static String get invalidHexAddressFormat => "invalidHexAddressFormat".tr;
  static String get unknownAddressFormat => "unknownAddressFormat".tr;
  static String get multiChainWalletPrivateKeyLengthException =>
      "multiChainWalletPrivateKeyLengthException".tr;
  static String get privateKeyFormatError32Bytes =>
      "privateKeyFormatError32Bytes".tr;
  static String get privateKeyFormatErrorHexOnly =>
      "privateKeyFormatErrorHexOnly".tr;
  static String get privateKeyAddressMismatch => "privateKeyAddressMismatch".tr;
  static String get sourceAddress => "sourceAddress".tr;
  static String get privateKeyVerificationFailed =>
      "privateKeyVerificationFailed".tr;
  static String get invalidHexAddressFormatDetail =>
      "invalidHexAddressFormatDetail".tr;
  static String get addressConversionFailed => "addressConversionFailed".tr;

  // Solana钱包服务相关翻译键
  static String get createSolanaWalletFailed => "createSolanaWalletFailed".tr;
  static String get importSolanaWalletFailed => "importSolanaWalletFailed".tr;
  static String get unableToParseSolanaPrivateKeyFormat =>
      "unableToParseSolanaPrivateKeyFormat".tr;
  static String get unableToParseSolanaHexPrivateKey =>
      "unableToParseSolanaHexPrivateKey".tr;
  static String get importSolanaPrivateKeyFailed =>
      "importSolanaPrivateKeyFailed".tr;
  static String get testPrivateKeyFailed => "testPrivateKeyFailed".tr;
  static String get importBase58SolanaPrivateKeyFailed =>
      "importBase58SolanaPrivateKeyFailed".tr;
  static String get deriveSolanaKeyFailed => "deriveSolanaKeyFailed".tr;
  static String get storeSolanaKeyPairFailed => "storeSolanaKeyPairFailed".tr;

  // 身份钱包服务相关翻译键
  static String get readIdentityWalletsFailed => "readIdentityWalletsFailed".tr;
  static String get saveMnemonicFailed => "saveMnemonicFailed".tr;
  static String get createIdentityWalletFailed =>
      "createIdentityWalletFailed".tr;
  static String get createWalletFromMnemonicFailed =>
      "createWalletFromMnemonicFailed".tr;
  static String get generateSingleChainWalletFailed =>
      "generateSingleChainWalletFailed".tr;
  static String get derivationPathNotFound => "derivationPathNotFound".tr;
  static String get normalizedChainType => "normalizedChainType".tr;
  static String get solanaWalletGenerationFailed =>
      "solanaWalletGenerationFailed".tr;
  static String get privateKeyCannotBeEmpty => "privateKeyCannotBeEmpty".tr;
  static String get privateKeyFormatIncorrect => "privateKeyFormatIncorrect".tr;
  static String get tronPrivateKeyImportFailed =>
      "tronPrivateKeyImportFailed".tr;
  static String get solanaPrivateKeyFormatIncorrect =>
      "solanaPrivateKeyFormatIncorrect".tr;
  static String get bitcoinPrivateKeyFormatIncorrect =>
      "bitcoinPrivateKeyFormatIncorrect".tr;
  static String get unsupportedChainTypeOrProcessingMethod =>
      "unsupportedChainTypeOrProcessingMethod".tr;
  static String get importIdentityWalletFailed =>
      "importIdentityWalletFailed".tr;
  static String get getIdentityWalletChainAddressFailed =>
      "getIdentityWalletChainAddressFailed".tr;
  static String get importSingleChainWalletFailed =>
      "importSingleChainWalletFailed".tr;

  // 单链钱包服务相关翻译键
  static String get getWalletListFailed => "getWalletListFailed".tr;
  static String get createSingleChainWalletFailed =>
      "createSingleChainWalletFailed".tr;
  static String get walletAlreadyExists => "walletAlreadyExists".tr;
  static String get walletAddedToList => "walletAddedToList".tr;
  static String get defaultPurple => "defaultPurple".tr;
  static String get defaultFirstIcon => "defaultFirstIcon".tr;
  static String get unsupportedChainTypeDetail =>
      "unsupportedChainTypeDetail".tr;
  static String get generateBitcoinWalletFailed =>
      "generateBitcoinWalletFailed".tr;
  static String get generateEthereumWalletFailed =>
      "generateEthereumWalletFailed".tr;
  static String get generateTronWalletFailed => "generateTronWalletFailed".tr;
  static String get generateBnbWalletFailed => "generateBnbWalletFailed".tr;
  static String get generateBitcoinAddressFromPrivateKeyFailed =>
      "generateBitcoinAddressFromPrivateKeyFailed".tr;
  static String get privateKeyToPublicKeyFailed =>
      "privateKeyToPublicKeyFailed".tr;
  static String get getDefaultWalletNameFailed =>
      "getDefaultWalletNameFailed".tr;
  static String get normalizeChainTypeFailed => "normalizeChainTypeFailed".tr;

  // 交易详情页面相关翻译键
  static String get time => "time".tr;
  static String get receivedFrom => "receivedFrom".tr;
  static String get transactionId => "transactionId".tr;
  static String get openBrowserFailed => "openBrowserFailed".tr;

  // 交易列表相关翻译键
  static String get loadTxHistoryFailed => "loadTxHistoryFailed".tr;
  static String get noTxRecords => "noTxRecords".tr;
  static String get chainAddressNotFound => "chainAddressNotFound".tr;
  static String get getChainAddressFailed => "getChainAddressFailed".tr;
  static String get noValidChainAddress => "noValidChainAddress".tr;
  static String get queryingTronTransactions => "queryingTronTransactions".tr;
  static String get queryingBscTransactions => "queryingBscTransactions".tr;
  static String get queryingSolanaTransactions =>
      "queryingSolanaTransactions".tr;
  static String get tronApiEmptyResponse => "tronApiEmptyResponse".tr;
  static String get bscApiEmptyResponse => "bscApiEmptyResponse".tr;
  static String get noSolanaTransactions => "noSolanaTransactions".tr;
  static String get successfullyParsedTransactions =>
      "successfullyParsedTransactions".tr;
  static String get transactionFormatFailed => "transactionFormatFailed".tr;
  static String get unknownTime => "unknownTime".tr;
  static String get unknownDate => "unknownDate".tr;
  static String get morning => "morning".tr;
  static String get afternoon => "afternoon".tr;
  static String get year => "year".tr;
  static String get month => "month".tr;
  static String get sent => "sent".tr;

  // 钱包密码设置页面相关翻译键
  static String get secureWallet => "secureWallet".tr;
  static String get pleaseConfirmPassword => "pleaseConfirmPassword".tr;
  static String get pleaseEnterYourPassword => "pleaseEnterYourPassword".tr;
  static String get passwordMismatch => "passwordMismatch".tr;
  static String get creatingWallet => "creatingWallet".tr;
  static String get creatingMultiChainWallet => "creatingMultiChainWallet".tr;
  static String get creatingChainWallet => "creatingChainWallet".tr;
  static String get verifyingPassword => "verifyingPassword".tr;
  static String get supportedChainsDescription =>
      "supportedChainsDescription".tr;
  static String get walletCreationFailed => "walletCreationFailed".tr;
  static String get identityWalletCreationFailed =>
      "identityWalletCreationFailed".tr;
  static String get walletRecoveryFailed => "walletRecoveryFailed".tr;
  static String get web3WalletPasswordError => "web3WalletPasswordError".tr;

  // 钱包密码验证页面相关翻译键
  static String get verifyWeb3WalletPassword => "verifyWeb3WalletPassword".tr;
  static String get pleaseEnter6DigitPassword => "pleaseEnter6DigitPassword".tr;
  static String get walletSelectionVerificationFailed =>
      "walletSelectionVerificationFailed".tr;
  static String get supportedChains => "supportedChains".tr;
  static String get loadingWalletData => "loadingWalletData".tr;
  static String get creatingWalletForSelectedChain =>
      "creatingWalletForSelectedChain".tr;
  static String get noIdentityWalletFound => "noIdentityWalletFound".tr;
  static String get mainIdentityWalletNotFound =>
      "mainIdentityWalletNotFound".tr;
  static String get walletSelectionFailed => "walletSelectionFailed".tr;
  static String get supportsTronBNBAndSolana => "supportsTronBNBAndSolana".tr;
  static String get recoveringWallet => "recoveringWallet".tr;
  static String get selectTime => "selectTime".tr;
  static String get last7Days => "last7Days".tr;
  static String get last30Days => "last30Days".tr;
  static String get last90Days => "last90Days".tr;
  static String get preparingMultiChainWallet => "preparingMultiChainWallet".tr;
  static String get preparingWalletForSelectedChain =>
      "preparingWalletForSelectedChain".tr;

  // 发送确认页面相关翻译键
  static String get energyOrBandwidthDeduction =>
      "energyOrBandwidthDeduction".tr;

  // 交易详情页面状态描述相关翻译键
  static String get confirmationsCount => "confirmationsCount".tr;
  static String get superNodeConfirmations => "superNodeConfirmations".tr;

  // 交易类型和状态相关翻译键
  static String get withdraw => "withdraw".tr;
  static String get deposit => "deposit".tr;
  static String get success => "success".tr;
  static String get pending => "pending".tr;
  static String get failed => "failed".tr;

  // 矿工费相关翻译键
  static String get estimatedMinerFeeLabel => "estimatedMinerFeeLabel".tr;

  /// "6位数字"
  static String get fundPwdFormt => 'fundPwdFormt'.tr;

  /// "详细资料"
  static String get personDetail => 'personDetail'.tr;

  /// "发起群聊"
  static String get startGroupChat => 'startGroupChat'.tr;

  /// "查找聊天记录"
  static String get searchChatHistory => 'searchChatHistory'.tr;

  /// "图片、视频、文件等"
  static String get searchChatDesc => 'searchChatDesc'.tr;

  /// "聊天设置"
  static String get chatSettings => 'chatSettings'.tr;

  /// "当前版本"
  static String get currentVersion => 'currentVersion'.tr;

  /// "我的邮箱"
  static String get myEmail => 'myEmail'.tr;

  /// "我的手机"
  static String get myPhone => 'myPhone'.tr;

  /// "邀请好友"
  static String get inviteFriends => 'inviteFriends'.tr;

  /// "我的主页"
  static String get myHomepage => 'myHomepage'.tr;

  /// "个人设置"
  static String get personSettings => 'personSettings'.tr;

  /// "备份助记词"
  static String get backupPhrase => 'backupPhrase'.tr;

  /// "合约地址"
  static String get contractAddress => 'contractAddress'.tr;

  /// "安全设置"
  static String get securitySettings => 'securitySettings'.tr;

  /// "实名认证"
  static String get realNameAuth => 'realNameAuth'.tr;

  /// "偏好设置"
  static String get preferences => 'preferences'.tr;

  /// "货币单位"
  static String get currencyUnit => 'currencyUnit'.tr;

  /// "主题样式"
  static String get themeStyle => 'themeStyle'.tr;

  /// "系统设置"
  static String get sysSettings => 'sysSettings'.tr;

  /// "客服中心"
  static String get customerCenter => 'customerCenter'.tr;

  /// "QQLink号码"
  static String get qqLinkNumber => 'qqLinkNumber'.tr;

  /// "预览字体大小"
  static String get previewFontSize => 'previewFontSize'.tr;

  /// "昨天 16:09"
  static String get previewDate => 'previewDate'.tr;

  /// "无法识别!"
  static String get unrecognized => 'unrecognized'.tr;

  /// "扫码结果："
  static String get scanResult => 'scanResult'.tr;

  /// "请输入您的邮箱"
  static String get enterEmialHint => 'enterEmialHint'.tr;

  /// "使用您的邮箱可登录"
  static String get useYourEmail => 'useYourEmail'.tr;

  /// "新增联系人"
  static String get addNewContact => 'addNewContact'.tr;

  /// "新增群组"
  static String get addNewGroup => 'addNewGroup'.tr;

  /// "新增圈子"
  static String get addNewCircle => 'addNewCircle'.tr;

  /// "关于"
  static String get about => 'about'.tr;

  /// "删除好友"
  static String get deleteFriend => 'deleteFriend'.tr;

  /// "已是最新版本"
  static String get alNewVersion => 'alNewVersion'.tr;

  /// "下载失败"
  static String get downloadFailed => 'downloadFailed'.tr;

  /// "下载中"
  static String get downloading => 'downloading'.tr;

  /// "最近使用"
  static String get recentUse => 'recentUse'.tr;

  /// "总资产"
  static String get totalAssets => 'Total Assets'.tr;

  /// "尚未创建共享钱包\n创建/加入"
  static String get walletListCreatingEmpty => 'walletListCreatingEmpty'.tr;

  /// "尚未创建共享钱包\n创建/加入"
  static String get walletListCreatedEmpty => 'walletListCreatedEmpty'.tr;

  /// "创建共享钱包"
  static String get createSharedWallet => 'Create Shared Wallet'.tr;

  /// "M-of-N 模式"
  static String get mOfNMode => 'M-of-N Mode'.tr;

  /// "此模式需要最后 M 个中的 N 个签名来花费/转移钱包中的资金。"
  static String get mnModeCreateInfo => 'mnModeCreateInfo'.tr;

  /// "您可以将每个所有者的权重设置为确认。每笔交易均获批准。"
  static String get weightModeCreateInfo => 'weightModeCreateInfo'.tr;

  /// "所需确认数 (M) / 所有者总数 (N)"
  static String get mnEditNumber => 'mnEditNumber'.tr;

  /// "所有者总数(N)"
  static String get memberTotal => 'memberTotal'.tr;

  /// "转账所需投票权重:"
  static String get weightVotingInfo => 'weightVotingInfo'.tr;

  /// "@m OF @n MODE"
  static String getmnModeValue$(String m, String n) =>
      'mnModeValue'.tr.replaceAll("@m", m).replaceAll("@n", n);

  /// "~@members/~@all 成员已确认"
  static TextSpan memberConfirmed(
      {required InlineSpan members, required InlineSpan all}) {
    return _rich({"members": members, "all": all}, 'memberConfirmed'.tr);
  }

  /// "等待中..."
  static String get waiting => 'waiting'.tr;

  /// "昵称"
  static String get nickName => 'nickName'.tr;

  /// "创建"
  static String get create => 'Create'.tr;

  /// "加入"
  static String get join => 'Join'.tr;

  /// "共享钱包详情"
  static String get sharedWalletDetails => 'Shared Wallet Details'.tr;

  /// "通知"
  static String get notification => 'Notification'.tr;

  /// "待处理 "
  static String get pendingg => 'Pending '.tr;

  /// "分配投票权重"
  static String get assignVotingWeight => 'Assign Voting Weight'.tr;

  /// "共享钱包列表"
  static String get sharedWalletList => 'Shared wallet list'.tr;

  /// "共享钱包邀请"
  static String get sharedWalletInvitation => 'Shared Wallet Invitation'.tr;

  /// "已创建"
  static String get created => 'Created'.tr;

  /// "创建中"
  static String get creating => 'Creating'.tr;

  /// "权重模式"
  static String get weightMode => 'Weight Mode'.tr;

  /// "共享钱包名称"
  static String get sharedWalletName => 'Shared wallet name'.tr;

  /// "输入钱包名称"
  static String get enterWalletName => 'Enter wallet name'.tr;

  /// "所有者总数"
  static String get totalNumberOfOwners => 'Total number of owners'.tr;

  /// "下一步"
  static String get next => 'Next'.tr;

  /// "平均分配"
  static String get eVENSPLIT => 'EVEN SPLIT'.tr;

  /// "分配剩余权重"
  static String get assignRemainingWeight => 'Assign remaining weight'.tr;

  /// "完成"
  static String get dONE => 'DONE'.tr;

  /// "清除"
  static String get cLEAR => 'CLEAR'.tr;

  /// "删除"
  static String get dELETE => 'DELETE'.tr;

  /// "邀请成员加入"
  static String get inviteMembersToJoin => 'invite members to join'.tr;

  /// "未完成"
  static String get incomplete => 'Incomplete'.tr;

  /// "请在 ~@date 之前确认"
  static TextSpan pleaseConfirmBefore({required InlineSpan date}) {
    return _rich({"date": date}, 'Please confirm before '.tr);
  }

  /// "几乎所有人都加入以创建钱包"
  static String get allMostJoinToCreateAWallet =>
      'All most join to create a wallet'.tr;

  /// "所有者"
  static String get owner => 'owner'.tr;

  /// "扫描并加入此共享钱包"
  static String get scanAndJoinThisSharedWallet =>
      'Scan and Join This Shared Wallet'.tr;

  /// "分享钱包邀请链接"
  static String get shareWalletInvitationLink =>
      'Share Wallet Invitation Link'.tr;

  /// "详情"
  static String get details => 'Details'.tr;

  /// "转出"
  static String get transferOut => 'Transfer out'.tr;

  /// "转入"
  static String get transferIn => 'Transfer in'.tr;

  /// "USDT"
  static String get uSDT => 'USDT'.tr;

  /// "修改钱包"
  static String get modifyWallet => 'Modify wallet'.tr;

  /// "确认"
  static String get confirmations => 'Confirmations'.tr;

  /// "创建钱包 @date"
  static String getcreateWalletDate$(String date) =>
      'Create wallet date'.tr.replaceAll("@date", date);

  /// "每日签到"
  static String get dailyCheckIn => 'Daily check-in'.tr;

  /// "规则"
  static String get rules => 'Rules'.tr;

  /// "签到奖励"
  static String get checkInRewards => 'Check-in rewards'.tr;

  /// "签到历史"
  static String get checkInHistory => 'Check-in history'.tr;

  /// "数据统计基于UTC+0时区。"
  static String get checkinTimezoneInfo => 'checkin-timezone-info'.tr;

  /// "获取补签卡"
  static String get getMakeUpCard => 'Get make-up card'.tr;

  /// "补签卡数量 @count"
  static String getmakeUpCardCount$(String count) =>
      'Make-up card count'.tr.replaceAll("@count", count);

  /// "分享邀请链接"
  static String get shareInvitationLink => 'Share invitation link'.tr;

  /// "完成闪电兑换"
  static String get completeALightningExchange =>
      'Complete a lightning exchange'.tr;

  /// "已完成"
  static String get completed => 'Completed'.tr;

  /// "开始"
  static String get toStart => 'To Start'.tr;

  /// "奖励"
  static String get reward => 'Reward'.tr;

  /// "分发中"
  static String get distributing => 'Distributing'.tr;

  /// "日期"
  static String get date => 'Date'.tr;

  /// "状态"
  static String get statusM => 'StatusM'.tr;

  /// "已发行"
  static String get issued => 'Issued'.tr;

  /// "本月签到"
  static String get monthsCheckIns => 'monthsCheckIns'.tr;

  /// "天"
  static String get days => 'Days'.tr;

  /// "签到提醒"
  static String get checkInReminder => 'CheckInReminder'.tr;

  /// "今天"
  static String get today => 'today'.tr;

  /// "还没有补签卡哦"
  static String get markUptitle => 'markUptitle'.tr;

  /// "完成任务可获得补卡"
  static String get markUpInfo => 'markUpInfo'.tr;

  /// "获取"
  static String get obtain => 'Obtain'.tr;

  /// "恭喜"
  static String get congrats => 'Congrats'.tr;

  /// "签到成功"
  static String get checkInSuccessful => 'Check-in successful'.tr;

  /// "查看"
  static String get view => 'View'.tr;

  /// "无签到记录"
  static String get noCheckInRecords => 'No check-in records'.tr;

  /// "盲盒"
  static String get blindBox => 'blindBox'.tr;

  /// "网络错误"
  static String get netError => 'netError'.tr;

  /// "补卡成功"
  static String get markUpSuccessful => 'markUpSuccessful'.tr;

  /// "优惠券"
  static String get coupon => 'coupon'.tr;

  /// "可用"
  static String get available => 'available'.tr;

  /// "已使用"
  static String get used => 'used'.tr;

  /// "无券使用记录"
  static String get noCouponUsed => 'noCouponUsed'.tr;

  /// "我的券"
  static String get myCoupon => 'myCoupon'.tr;

  /// "商店"
  static String get store => 'store'.tr;

  /// "已过期"
  static String get expired => 'expired'.tr;

  /// "优惠码"
  static String get couponCode => 'couponCode'.tr;

  /// "有效期至 @date"
  static String getvalidUntil$(String date) =>
      'validUntil'.tr.replaceAll("@date", date);

  /// "优惠折扣"
  static String get discount => 'discount'.tr;

  /// "无更多历史"
  static String get noMore => 'noMore'.tr;

  /// "立即加入"
  static String get joinNow => 'Join Now'.tr;

  /// "交易幸运抽奖"
  static String get tradingLuckyDraw => 'Trading Lucky Draw'.tr;

  /// "活动结束倒计时:"
  static String get eventEndsIn => 'Event ends in'.tr;

  /// "立即完成"
  static String get completeNow => 'Complete Now'.tr;

  /// "幸运抽奖"
  static String get luckyDraw => 'Lucky Draw'.tr;

  /// "分享"
  static String get share => 'Share'.tr;

  /// "立即抽奖"
  static String get drawNow => 'Draw Now'.tr;

  /// "我的奖励"
  static String get myRewards => 'My Rewards'.tr;

  /// "资金密码"
  static String get fundPassword => 'fundPassword'.tr;

  /// "请输入资金密码"
  static String get enterFundPassword => 'enterFundPassword'.tr;

  /// "密码必须包含："
  static String get passwordRequirements => 'passwordRequirements'.tr;

  /// "8-32位字符"
  static String get $8to32Chars => '8to32Chars'.tr;

  /// "至少一个大写字母"
  static String get atLeastOneUppercase => 'atLeastOneUppercase'.tr;

  /// "至少一个数字"
  static String get atLeastOneNumber => 'atLeastOneNumber'.tr;

  /// "至少一个特殊字符(!@#$%^&*(),.?\":{}|<>)"
  static String get atLeastOneSpecialChar => 'atLeastOneSpecialChar'.tr;

  /// "两次密码输入一致"
  static String get passwordsMatch => 'passwordsMatch'.tr;

  /// "确认资金密码"
  static String get confirmFundPassword => 'confirmFundPassword'.tr;

  /// "请再次输入资金密码"
  static String get reEnterFundPassword => 'reEnterFundPassword'.tr;

  /// "邮箱验证码"
  static String get emailVerificationCode => 'emailVerificationCode'.tr;

  /// "发送中..."
  static String get sending => 'sending'.tr;

  /// "设置资金密码"
  static String get setFundPassword => 'setFundPassword'.tr;

  /// "重置资金密码"
  static String get resetFundPassword => 'resetFundPassword'.tr;

  /// "未找到邮箱地址，请先设置邮箱"
  static String get emailNotFound => 'emailNotFound'.tr;

  /// "验证码发送失败"
  static String get verificationCodeFailed => 'verificationCodeFailed'.tr;

  /// "发送验证码失败，请重试"
  static String get sendCodeFailed => 'sendCodeFailed'.tr;

  /// "设置资金密码失败"
  static String get setPasswordFailed => 'setPasswordFailed'.tr;

  /// "设置资金密码失败，请重试"
  static String get setPasswordFailedRetry => 'setPasswordFailedRetry'.tr;

  /// "重置资金密码失败"
  static String get resetPasswordFailed => 'resetPasswordFailed'.tr;

  /// "重置资金密码失败，请重试"
  static String get resetPasswordFailedRetry => 'resetPasswordFailedRetry'.tr;

  /// "Indonesia"
  static String get indonesia => 'Indonesia'.tr;

  /// "日本語"
  static String get japanese => 'Japanese'.tr;

  /// "한국어"
  static String get korean => 'Korean'.tr;

  /// "Melayu"
  static String get malay => 'Malay'.tr;

  /// "ไทย"
  static String get thai => 'Thai'.tr;

  /// "Tiếng Việt"
  static String get vietnamese => 'Vietnamese'.tr;

  /// "繁體中文"
  static String get traditionalChinese => 'TraditionalChinese'.tr;

  /// "完成"
  static String get complete => 'complete'.tr;

  /// "密码管理"
  static String get passwordManagement => 'passwordManagement'.tr;

  /// "实名认证"
  static String get realNameVerification => 'realNameVerification'.tr;

  /// "谷歌身份验证器"
  static String get googleAuthenticator => 'googleAuthenticator'.tr;

  /// "地址簿"
  static String get addressBook => 'addressBook'.tr;

  /// "请先选择一个钱包"
  static String get selectWalletFirst => 'selectWalletFirst'.tr;

  /// "验证钱包密码"
  static String get verifyWalletPassword => 'verifyWalletPassword'.tr;

  /// "请输入钱包密码以备份助记词"
  static String get enterPasswordToBackup => 'enterPasswordToBackup'.tr;

  /// "钱包备份完成！"
  static String get walletBackupComplete => 'walletBackupComplete'.tr;

  /// "密码验证失败，请重试"
  static String get passwordVerificationFailed =>
      'passwordVerificationFailed'.tr;

  /// "备份方法"
  static String get backupMethod => 'backupMethod'.tr;

  /// "导出助记词"
  static String get exportMnemonic => 'exportMnemonic'.tr;

  /// "获取您的12个单词恢复短语，随时恢复您的钱包"
  static String get getRecoveryPhrase => 'getRecoveryPhrase'.tr;

  /// "导出私钥"
  static String get exportPrivateKey => 'exportPrivateKey'.tr;

  /// "导出钱包私钥，请妥善保管"
  static String get exportWalletPrivateKey => 'exportWalletPrivateKey'.tr;

  /// "请输入钱包密码以导出私钥"
  static String get enterPasswordToExport => 'enterPasswordToExport'.tr;

  /// "钱包设置"
  static String get walletSettings => 'walletSettings'.tr;

  /// ": "
  static String get colonSpace => 'colonSpace'.tr;

  /// "安全验证方法"
  static String get securityVerificationMethod =>
      'securityVerificationMethod'.tr;

  /// "邮箱验证"
  static String get emailVerification => 'emailVerification'.tr;

  /// "获取验证码"
  static String get getVerificationCode => 'getVerificationCode'.tr;

  /// "绑定谷歌验证器"
  static String get bindGoogleAuthenticator => 'bindGoogleAuthenticator'.tr;

  /// "安全密钥"
  static String get securityKey => 'securityKey'.tr;

  /// "复制"
  static String get copy => 'copy'.tr;

  /// "输入谷歌验证码"
  static String get enterGoogleCode => 'enterGoogleCode'.tr;

  /// "粘贴"
  static String get paste => 'paste'.tr;

  /// "绑定成功"
  static String get bindSuccess => 'bindSuccess'.tr;

  /// "绑定失败"
  static String get bindFailed => 'bindFailed'.tr;

  /// "绑定失败，请重试"
  static String get bindFailedRetry => 'bindFailedRetry'.tr;

  /// "解绑谷歌验证器"
  static String get unbindGoogleAuthenticator => 'unbindGoogleAuthenticator'.tr;

  /// "获取验证器信息失败"
  static String get getAuthenticatorInfoFailed =>
      'getAuthenticatorInfoFailed'.tr;

  /// "获取谷歌验证器失败，请重试"
  static String get getGoogleAuthenticatorFailed =>
      'getGoogleAuthenticatorFailed'.tr;

  /// "点击刷新"
  static String get refresh => 'refresh'.tr;

  /// "暂无资产"
  static String get noAssets => 'noAssets'.tr;

  /// "24 小时变化 ~@v"
  static TextSpan $24hChange({required InlineSpan v}) {
    return _rich({"v": v}, '24hChange'.tr);
  }

  /// "选择钱包失败: @e"
  static String getwalletSelectFailed$(String e) =>
      'walletSelectFailed'.tr.replaceAll("@e", e);

  /// "托管钱包"
  static String get custodialWallet => 'custodialWallet'.tr;

  /// "Web3 钱包"
  static String get web3Wallet => 'web3Wallet'.tr;

  /// "资产"
  static String get assets => 'assets'.tr;

  /// "暂无资产数据"
  static String get noAssetData => 'noAssetData'.tr;

  /// "总资产估值"
  static String get totalAssetValue => 'totalAssetValue'.tr;

  /// "价值"
  static String get value => 'value'.tr;

  /// "活动"
  static String get activity => 'activity'.tr;

  /// "充值详情"
  static String get depositDetails => 'depositDetails'.tr;

  /// "链上充值"
  static String get onChainDeposit => 'onChainDeposit'.tr;

  /// "充值地址"
  static String get depositAddress => 'depositAddress'.tr;

  /// "充币记录"
  static String get depositRecords => 'depositRecords'.tr;

  /// "暂无数据"
  static String get noData => 'noData'.tr;

  /// "数量"
  static String get amount => 'amount'.tr;

  /// "手续费"
  static String get fee => 'fee'.tr;

  /// "搜索币种"
  static String get searchCoin => 'searchCoin'.tr;

  /// "热门币种"
  static String get popularCoins => 'popularCoins'.tr;

  /// "未找到相关币种"
  static String get noCoinFound => 'noCoinFound'.tr;

  /// "完成身份认证"
  static String get completeVerification => 'completeVerification'.tr;

  /// "操作失败"
  static String get operationFailed => 'operationFailed'.tr;

  /// "您的身份认证已通过"
  static String get verificationApproved => 'verificationApproved'.tr;

  /// "您的身份认证正在审核中，请耐心等待"
  static String get verificationPending => 'verificationPending'.tr;

  /// "完成身份认证有助于保障您的账号安全，并确保符合当地法律法规的要求，让您自由使用我们平台的各项服务。"
  static String get verificationBenefits => 'verificationBenefits'.tr;

  /// "您提供的信息以及资料仅用于身份认证"
  static String get infoUsage => 'infoUsage'.tr;

  /// "验证已提交，等待审核"
  static String get verificationSubmitted => 'verificationSubmitted'.tr;

  /// "确认您的居住国家或地区"
  static String get confirmResidence => 'confirmResidence'.tr;

  /// "国家/地区"
  static String get countryRegion => 'countryRegion'.tr;

  /// "选择国家"
  static String get selectCountry => 'selectCountry'.tr;

  /// "搜索国家"
  static String get searchCountry => 'searchCountry'.tr;

  /// "未找到数据"
  static String get noDataFound => 'noDataFound'.tr;

  /// "整个流程仅需 5 分钟。请完成以下步骤："
  static String get processTime => 'processTime'.tr;

  /// "证件以及人脸识别认证"
  static String get idAndFaceVerification => 'idAndFaceVerification'.tr;

  /// "注意：支持使用各个国家的身份证、护照等进行认证（需使用证件原件）"
  static String get note => 'note'.tr;

  /// "提示"
  static String get alert => 'alert'.tr;

  /// "请务必使用证件原件！不允许使用证件照片等进行验证提交。每人每天最多只能尝试两次！"
  static String get strictVerificationNotice => 'strictVerificationNotice'.tr;

  /// "真实姓名"
  static String get realName => 'realName'.tr;

  /// "请输入真实姓名"
  static String get enterRealName => 'enterRealName'.tr;

  /// "姓名必须与身份证一致"
  static String get nameMustMatchId => 'nameMustMatchId'.tr;

  /// "开始验证"
  static String get startVerification => 'startVerification'.tr;

  /// "身份验证已完成"
  static String get verificationCompleted => 'verificationCompleted'.tr;

  /// "身份验证已完成"
  static String get verificationCompletedBit => 'verificationCompletedBit'.tr;

  /// "身份验证已完成"
  static String get verificationCompletedBitPro =>
      'verificationCompletedBitPro'.tr;

  /// "获取国家列表出错: @e"
  static String getget_country_list_error$(String e) =>
      'get_country_list_error'.tr.replaceAll("@e", e);

  /// "认证失败"
  static String get authentication_failed => 'authentication_failed'.tr;

  /// "获取国家列表失败"
  static String get get_country_list_failed => 'get_country_list_failed'.tr;

  /// "已完成认证"
  static String get authentication_completed => 'authentication_completed'.tr;

  /// "认证审核中"
  static String get authentication_in_review => 'authentication_in_review'.tr;

  /// "立即验证"
  static String get verify_now => 'verify_now'.tr;

  /// "钱包创建失败 @e"
  static String getwallet_creation_failed$(String e) =>
      'wallet_creation_failed'.tr.replaceAll("@e", e);

  /// "共享钱包"
  static String get shared_wallet => 'shared_wallet'.tr;

  /// "文件传输助手"
  static String get file_transfer_assistant => 'file_transfer_assistant'.tr;

  /// "可用余额"
  static String get availableBalance => 'availableBalance'.tr;

  /// "账单"
  static String get bill => 'bill'.tr;

  /// "全部"
  static String get all => 'all'.tr;

  /// "现货划转"
  static String get spot_transfer => 'spot_transfer'.tr;

  /// "现货买入"
  static String get spot_buy => 'spot_buy'.tr;

  /// "现货卖出"
  static String get spot_sell => 'spot_sell'.tr;

  /// "返佣奖励"
  static String get rebate_reward => 'rebate_reward'.tr;

  /// "内部转入"
  static String get internal_transfer_in => 'internal_transfer_in'.tr;

  /// "内部转出"
  static String get internal_transfer_out => 'internal_transfer_out'.tr;

  /// "由策略账户转入"
  static String get strategy_transfer_in => 'strategy_transfer_in'.tr;

  /// "转至策略账户"
  static String get strategy_transfer_out => 'strategy_transfer_out'.tr;

  /// "由合约账户转入"
  static String get contract_transfer_in => 'contract_transfer_in'.tr;

  /// "转至合约账户"
  static String get contract_transfer_out => 'contract_transfer_out'.tr;

  /// "由法币账户转入"
  static String get fiat_transfer_in => 'fiat_transfer_in'.tr;

  /// "转出至法币账户"
  static String get fiat_transfer_out => 'fiat_transfer_out'.tr;

  /// "佣金支出"
  static String get commission_expense => 'commission_expense'.tr;

  /// "类型"
  static String get type => 'type'.tr;

  /// "余额"
  static String get balance => 'balance'.tr;

  /// "全部币种"
  static String get all_currencies => 'all_currencies'.tr;

  /// "@start 至 @end"
  static String getstart_to_end$(String start, String end) =>
      'start_to_end'.tr.replaceAll("@start", start).replaceAll("@end", end);

  /// "预估矿工费\n@fee @symbol"
  static String getestimated_miner_fee$(String fee, String symbol) =>
      'estimated_miner_fee'
          .tr
          .replaceAll("@fee", fee)
          .replaceAll("@symbol", symbol);

  /// "至区块链地址"
  static String get to_blockchain_address => 'to_blockchain_address'.tr;

  /// "至QQLink账户"
  static String get to_QQLink_account => 'to_QQLink_account'.tr;

  /// "链名称"
  static String get chain_name => 'chain_name'.tr;

  /// "对方地址"
  static String get recipient_address => 'recipient_address'.tr;

  /// "输入或者选择地址"
  static String get enter_or_select_address => 'enter_or_select_address'.tr;

  /// "收款方式"
  static String get payment_method => 'payment_method'.tr;

  /// "收款账户"
  static String get receiving_account => 'receiving_account'.tr;

  /// "请输入UID"
  static String get enter_UID => 'enter_UID'.tr;

  /// "备注（可选）"
  static String get note_optional => 'note_optional'.tr;

  /// "请输入备注信息"
  static String get enter_note => 'enter_note'.tr;

  /// "输入币种数量 @coin"
  static String getenter_amount$(String coin) =>
      'enter_amount'.tr.replaceAll("@coin", coin);

  /// "可用余额 @coin"
  static String getavailable_balance$(String coin) =>
      'available_balance'.tr.replaceAll("@coin", coin);

  /// "最小提币数量 @min @coin"
  static String getmin_withdrawal$(String min, String coin) =>
      'min_withdrawal'.tr.replaceAll("@min", min).replaceAll("@coin", coin);

  /// "转出"
  static String get transfer => 'transfer'.tr;

  /// "优惠@count折"
  static String getdiscountC$(String count) =>
      'discountC'.tr.replaceAll("@count", count);

  /// "提币数量不能超过可用余额"
  static String get exceeds_balance => 'exceeds_balance'.tr;

  /// "请输入有效的提币数量"
  static String get invalid_amount => 'invalid_amount'.tr;

  /// "提币数量不能低于最小提币数量@amount"
  static String getbelow_min$(String amount) =>
      'below_min'.tr.replaceAll("@amount", amount);

  /// "提币确认"
  static String get confirm_withdrawal => 'confirm_withdrawal'.tr;

  /// "到账数量"
  static String get received_amount => 'received_amount'.tr;

  /// "提币网络"
  static String get withdrawal_network => 'withdrawal_network'.tr;

  /// "提币地址"
  static String get withdrawal_address => 'withdrawal_address'.tr;

  /// "无法识别二维码内容"
  static String get qr_error => 'qr_error'.tr;

  /// "修改Web3钱包密码"
  static String get change_web3_password => 'change_web3_password'.tr;

  /// "修改资金密码"
  static String get change_fund_password => 'change_fund_password'.tr;

  /// "两次输入的密码不一致，请重新确认"
  static String get password_mismatch => 'password_mismatch'.tr;

  /// "重新发送 (@sec 秒)"
  static String getresend$(String sec) => 'resend'.tr.replaceAll("@sec", sec);

  /// "请输入邮箱验证码"
  static String get enter_email_code => 'enter_email_code'.tr;

  /// "您的@symbol地址"
  static String getyour_symbol_address$(String symbol) =>
      'your_symbol_address'.tr.replaceAll("@symbol", symbol);

  /// "您在@chainName网络上的@symbol地址"
  static String getyour_symbol_address_on_chain$(
          String chainName, String symbol) =>
      'your_symbol_address_on_chain'
          .tr
          .replaceAll("@chainName", chainName)
          .replaceAll("@symbol", symbol);

  /// "仅在@chainSymbol网络上接收@symbol"
  static String getreceive_symbol_on_chain$(
          String chainSymbol, String symbol) =>
      'receive_symbol_on_chain'
          .tr
          .replaceAll("@chainSymbol", chainSymbol)
          .replaceAll("@symbol", symbol);

  /// "分享功能"
  static String get share_feature => 'share_feature'.tr;

  /// "最近转出"
  static String get recent_transfers_out => 'recent_transfers_out'.tr;

  /// "选择"
  static String get select => 'select'.tr;

  /// "无效的助记词或私钥格式"
  static String get invalid_mnemonic_or_private_key =>
      'invalid_mnemonic_or_private_key'.tr;

  /// "操作错误"
  static String get operation_error => 'operation_error'.tr;

  /// "请先验证密码"
  static String get verify_password_first => 'verify_password_first'.tr;

  /// "正在导入钱包..."
  static String get importing_wallet => 'importing_wallet'.tr;

  /// "多链钱包只支持助记词导入"
  static String get multichain_wallet_mnemonic_only =>
      'multichain_wallet_mnemonic_only'.tr;

  /// "导入钱包失败"
  static String get wallet_import_failed => 'wallet_import_failed'.tr;

  /// "导入单链钱包失败"
  static String get single_chain_wallet_import_failed =>
      'single_chain_wallet_import_failed'.tr;

  /// "正在创建@chainType钱包..."
  static String getcreating_chain_type_wallet$(String chainType) =>
      'creating_chain_type_wallet'.tr.replaceAll("@chainType", chainType);

  /// "导入@type"
  static String getimport_type$(String type) =>
      'import_type'.tr.replaceAll("@type", type);

  /// "单链钱包"
  static String get single_chain_wallet => 'single_chain_wallet'.tr;

  /// "正在创建多链钱包"
  static String get creating_multichain_wallet =>
      'creating_multichain_wallet'.tr;

  /// "最大"
  static String get max => 'max'.tr;

  /// "无法获取矿工费估算，请稍后再试"
  static String get fee_estimation_failed => 'fee_estimation_failed'.tr;

  /// "购买能量失败"
  static String get energy_purchase_failed => 'energy_purchase_failed'.tr;

  /// "USDT合约地址不能为空"
  static String get usdt_contract_empty => 'usdt_contract_empty'.tr;

  /// "获取私钥失败：私钥为空"
  static String get private_key_empty => 'private_key_empty'.tr;

  /// "交易创建失败：未获取到交易ID"
  static String get tx_creation_failed => 'tx_creation_failed'.tr;

  /// "TRON交易失败"
  static String get tron_tx_failed => 'tron_tx_failed'.tr;

  /// "SPL代币合约地址不能为空"
  static String get spl_token_empty => 'spl_token_empty'.tr;

  /// "发送Solana交易失败"
  static String get solana_send_failed => 'solana_send_failed'.tr;

  /// "从助记词发送Solana交易失败"
  static String get solana_mnemonic_failed => 'solana_mnemonic_failed'.tr;

  /// "处理Solana交易时出错"
  static String get solana_tx_error => 'solana_tx_error'.tr;

  /// "ERC20代币地址不能为空"
  static String get erc20_empty => 'erc20_empty'.tr;

  /// "以太坊交易失败"
  static String get ethereum_tx_failed => 'ethereum_tx_failed'.tr;

  /// "BEP20代币地址不能为空"
  static String get bep20_empty => 'bep20_empty'.tr;

  /// "BNB链交易发送失败"
  static String get bnb_send_failed => 'bnb_send_failed'.tr;

  /// "获取BNB私钥失败"
  static String get bnb_key_failed => 'bnb_key_failed'.tr;

  /// "示例比特币交易ID"
  static String get btc_tx_example => 'btc_tx_example'.tr;

  /// "不支持的链类型"
  static String get unsupported_chain => 'unsupported_chain'.tr;

  /// "交易广播失败"
  static String get broadcast_failed => 'broadcast_failed'.tr;

  /// "付款钱包"
  static String get payment_wallet => 'payment_wallet'.tr;

  /// "付款网络"
  static String get payment_network => 'payment_network'.tr;

  /// "确认发送"
  static String get confirm_send => 'confirm_send'.tr;

  /// "加载中..."
  static String get loading => 'loading'.tr;

  /// "交易发送成功但无法获取签名"
  static String get signature_missing => 'signature_missing'.tr;

  /// "发送方没有该代币的账户，请先获取该代币"
  static String get no_token_account => 'no_token_account'.tr;

  /// "交易发送失败，返回结果中无result字段"
  static String get no_result_field => 'no_result_field'.tr;

  /// "SPL代币交易失败"
  static String get spl_token_failed => 'spl_token_failed'.tr;

  /// "无法获取区块哈希"
  static String get blockhash_failed => 'blockhash_failed'.tr;

  /// "Solana RPC调用失败"
  static String get solana_rpc_failed => 'solana_rpc_failed'.tr;

  /// "RPC请求返回错误"
  static String get rpc_error => 'rpc_error'.tr;

  /// "RPC响应缺少结果字段"
  static String get missing_result => 'missing_result'.tr;

  /// "RPC响应的result字段为null"
  static String get null_result => 'null_result'.tr;

  /// "Solana RPC调用 @method 失败"
  static String getmethod_rpc_failed$(String method) =>
      'method_rpc_failed'.tr.replaceAll("@method", method);

  /// "签名交易失败"
  static String get sign_failed => 'sign_failed'.tr;

  /// "构建SOL转账交易失败"
  static String get sol_transfer_failed => 'sol_transfer_failed'.tr;

  /// "指令缺少accounts或keys字段"
  static String get missing_fields => 'missing_fields'.tr;

  /// "accounts/keys字段不是列表类型"
  static String get invalid_field_type => 'invalid_field_type'.tr;

  /// "创建Solana交易失败"
  static String get solana_tx_failed => 'solana_tx_failed'.tr;

  /// "能量购买成功"
  static String get energy_purchase_success => 'energy_purchase_success'.tr;

  /// "RPC请求失败"
  static String get rpc_request_failed => 'rpc_request_failed'.tr;

  /// "站内收款"
  static String get internal_receiving => 'internal_receiving'.tr;

  /// "扫描二维码，向我支付"
  static String get scan_qr_payment => 'scan_qr_payment'.tr;

  /// "注意"
  static String get attention => 'attention'.tr;

  /// "请仔细核查转账地址，非正确币种接收地址，会导致资产无法找回。"
  static String get address_verification_warning =>
      'address_verification_warning'.tr;

  /// "1. 最小充值金额大于：@minDeposit @selectedCoin，小于最小金额的充值将不会上账且无法追回。"
  static String getmin_deposit_warning$(
          String minDeposit, String selectedCoin) =>
      'min_deposit_warning'
          .tr
          .replaceAll("@minDeposit", minDeposit)
          .replaceAll("@selectedCoin", selectedCoin);

  /// "2. 请勿向上述地址充值任何非@selectedCoin_@chainProtocol 资产，否则资产将不可找回。"
  static String getwrong_asset_warning$(
          String selectedCoin_, String chainProtocol) =>
      'wrong_asset_warning'
          .tr
          .replaceAll("@selectedCoin_", selectedCoin_)
          .replaceAll("@chainProtocol", chainProtocol);

  /// "3. 您充值至上述地址后，需要整个网络节点的确认，@depositBlock次网络确认后到账，@depositBlock次网络确认后可提币。"
  static String getconfirmation_requirements$(String depositBlock) =>
      'confirmation_requirements'.tr.replaceAll("@depositBlock", depositBlock);

  /// "4. 请务必确认电脑以及浏览器安全，防止信息被篡改或钓鱼。"
  static String get security_warning => 'security_warning'.tr;

  /// "收款"
  static String get receiving => 'receiving'.tr;

  /// "获取链路信息失败"
  static String get get_link_info_failed => 'get_link_info_failed'.tr;

  /// "获取充值地址失败"
  static String get get_deposit_address_failed =>
      'get_deposit_address_failed'.tr;

  /// "获取钱包地址失败"
  static String get get_wallet_address_failed => 'get_wallet_address_failed'.tr;

  /// "未使用"
  static String get unused => 'unused'.tr;

  /// "我的二维码"
  static String get myQR => 'myQR'.tr;

  /// "QQLink 扫描支付"
  static String get scanToPay => 'scanToPay'.tr;

  /// "注意！这个地址只适用于 QQLink 账户"
  static String get addressNote => 'addressNote'.tr;

  /// "分享我的地址"
  static String get shareAddress => 'shareAddress'.tr;

  /// "我的QQLink地址：@userEmail\n扫描二维码添加我为好友"
  static String getmyQQLinkAddress$(String userEmail) =>
      'myQQLinkAddress'.tr.replaceAll("@userEmail", userEmail);

  /// "处理中"
  static String get processing => 'processing'.tr;

  /// "未知"
  static String get unknown => 'unknown'.tr;

  /// "保护基金"
  static String get protectionFund => 'protectionFund'.tr;

  /// "资产安全是我们的首要任务"
  static String get assetSafety => 'assetSafety'.tr;

  /// "我们实时监控资金安全"
  static String get fundMonitoring => 'fundMonitoring'.tr;

  /// "当前基金估值"
  static String get currentFundValuation => 'currentFundValuation'.tr;

  /// "保护基金钱包"
  static String get protectionFundWallet => 'protectionFundWallet'.tr;

  /// "注: 基金估值每小时更新一次"
  static String get valuationNote => 'valuationNote'.tr;

  /// "为什么需要保护基金?"
  static String get whyProtectionFund => 'whyProtectionFund'.tr;

  /// "保护基金是我们为用户资产安全设立的专项基金。该基金由独立的第三方托管,用于在极端市场情况下保护用户资产。"
  static String get protectionFundDesc => 'protectionFundDesc'.tr;

  /// "外部地址"
  static String get externalAddress => 'externalAddress'.tr;

  /// "下午"
  static String get pm => 'pm'.tr;

  /// "上午"
  static String get am => 'am'.tr;

  /// "BSC API请求失败"
  static String get bscApiFailed => 'bscApiFailed'.tr;

  /// "Helius API请求失败"
  static String get heliusApiFailed => 'heliusApiFailed'.tr;

  /// "Helius Parse API请求失败"
  static String get heliusParseFailed => 'heliusParseFailed'.tr;

  /// "提现详情"
  static String get withdrawalDetails => 'withdrawalDetails'.tr;

  /// "提现类型"
  static String get withdrawalType => 'withdrawalType'.tr;

  /// "提现方式"
  static String get withdrawalMethod => 'withdrawalMethod'.tr;

  /// "再次提现"
  static String get withdrawAgain => 'withdrawAgain'.tr;

  /// "提交成功"
  static String get submitSuccess => 'submitSuccess'.tr;

  /// "普通提现"
  static String get normalWithdrawal => 'normalWithdrawal'.tr;

  /// "内部提现"
  static String get internalWithdrawal => 'internalWithdrawal'.tr;

  /// "链上转账"
  static String get onChainTransfer => 'onChainTransfer'.tr;

  /// "收款邮箱"
  static String get receivingEmail => 'receivingEmail'.tr;

  /// "地址"
  static String get address => 'address'.tr;

  /// "收款UID"
  static String get receivingUID => 'receivingUID'.tr;

  /// "提现记录"
  static String get withdrawalRecords => 'withdrawalRecords'.tr;

  /// "暂无记录"
  static String get noRecords => 'noRecords'.tr;

  /// "安全验证"
  static String get securityVerification => 'securityVerification'.tr;

  /// "切换验证方式"
  static String get switchVerification => 'switchVerification'.tr;

  /// "请输入6位验证码"
  static String get enter6DigitCode => 'enter6DigitCode'.tr;

  /// "提币数量无效"
  static String get invalidWithdrawalAmount => 'invalidWithdrawalAmount'.tr;

  /// "UID格式无效"
  static String get invalidUIDFormat => 'invalidUIDFormat'.tr;

  /// "邮箱格式无效"
  static String get invalidEmailFormat => 'invalidEmailFormat'.tr;

  /// "转账方式无效"
  static String get invalidTransferMethod => 'invalidTransferMethod'.tr;

  /// "提币地址不能为空"
  static String get emptyWithdrawalAddress => 'emptyWithdrawalAddress'.tr;

  /// "提币申请已提交，请等待处理"
  static String get withdrawalSubmitted => 'withdrawalSubmitted'.tr;

  /// "提币失败"
  static String get withdrawalFailed => 'withdrawalFailed'.tr;

  /// "网络请求失败，请重试"
  static String get networkRequestFailed => 'networkRequestFailed'.tr;

  /// "验证码已发送到您的邮箱"
  static String get verificationCodeSent => 'verificationCodeSent'.tr;

  /// "API返回空结果"
  static String get apiEmptyResult => 'apiEmptyResult'.tr;

  /// "本次操作必须验证项"
  static String get mustVerify => 'mustVerify'.tr;

  /// "已收到"
  static String get receivedd => 'receivedd'.tr;

  /// "审核通过"
  static String get approvedd => 'approvedd'.tr;

  /// "或"
  static String get orr => 'orr'.tr;

  /// "谷歌身份验证器（未绑定）"
  static String get googleAuthenticatorUnbind => 'googleAuthenticatorUnbind'.tr;

  /// "注册"
  static String get register => 'register'.tr;

  /// "设置登录密码"
  static String get setLoginPassword => 'setLoginPassword'.tr;

  /// "为避免忘记密码，请再次输入上面的密码"
  static String get passwordReminder => 'passwordReminder'.tr;

  /// "登录密码由一组6位的数字构成，是您登录QQLink的认证密码"
  static String get passwordDescription => 'passwordDescription'.tr;

  /// "选择注册方式"
  static String get selectRegistrationMethod => 'selectRegistrationMethod'.tr;

  /// "创建QQLink账号"
  static String get createQQLinkAccount => 'createQQLinkAccount'.tr;

  /// "使用邮箱注册"
  static String get registerWithEmail => 'registerWithEmail'.tr;

  /// "使用您的邮箱登录"
  static String get loginWithEmail => 'loginWithEmail'.tr;

  /// "使用您的QQLink账号登录"
  static String get loginWithQQLink => 'loginWithQQLink'.tr;

  /// "选择登录方式"
  static String get selectLoginMethod => 'selectLoginMethod'.tr;

  /// "确认您的密码"
  static String get confirmPasswordd => 'confirmPasswordd'.tr;

  /// "QQLink账号"
  static String get confirmPqqLinkAccounttasswordd =>
      'confirmPqqLinkAccounttasswordd'.tr;

  /// "错误"
  static String get error => 'error'.tr;

  /// "恢复钱包中..."
  static String get restoringWallet => 'restoringWallet'.tr;

  /// "创建钱包中..."
  static String get creatingWallett => 'creatingWallett'.tr;

  /// "复制UI配置文件失败"
  static String get copyUIConfigFailed => 'copyUIConfigFailed'.tr;

  /// "请输入正确的邮箱验证码"
  static String get enter_correct_email_code => 'enter_correct_email_code'.tr;

  /// "请输入正确的谷歌验证码"
  static String get enter_correct_google_code => 'enter_correct_google_code'.tr;

  /// "解绑成功"
  static String get unbind_success => 'unbind_success'.tr;

  /// "解绑失败"
  static String get unbind_fail => 'unbind_fail'.tr;

  /// "解绑失败，请重试"
  static String get unbind_retry => 'unbind_retry'.tr;

  /// "为了您的账户安全，需要验证您的邮箱和谷歌验证器"
  static String get security_verification => 'security_verification'.tr;

  /// "谷歌验证码"
  static String get google_code => 'google_code'.tr;

  /// "请输入谷歌验证码"
  static String get enter_google_code => 'enter_google_code'.tr;

  /// "确认解绑"
  static String get confirm_unbind => 'confirm_unbind'.tr;

  /// "注意：解绑后您将无法使用谷歌验证器进行二次验证，为了您的账户安全，建议您重新绑定。"
  static String get unbind_warning => 'unbind_warning'.tr;

  /// "更多"
  static String get more => 'more'.tr;

  /// "保存图片"
  static String get save_image => 'save_image'.tr;

  /// "分享到"
  static String get share_to => 'share_to'.tr;

  /// "收藏"
  static String get favorite => 'favorite'.tr;

  /// "收藏"
  static String get add_to_favorites => 'add_to_favorites'.tr;

  /// "次"
  static String get times => 'times'.tr;

  /// "使用次数"
  static String get usage_count => 'usage_count'.tr;

  /// "减免"
  static String get discountt => 'discountt'.tr;

  /// "文本"
  static String get text => 'text'.tr;

  /// "补"
  static String get mark_up => 'mark_up'.tr;

  /// "请输入正确的邮箱"
  static String get enter_valid_email => 'enter_valid_email'.tr;

  /// "红包"
  static String get red_packet => 'red_packet'.tr;

  /// "使用您的@type可登录"
  static String getlogin_with_your_account$(String type) =>
      'login_with_your_account'.tr.replaceAll("@type", type);

  /// "我"
  static String get me => 'me'.tr;

  /// "静音"
  static String get mute => 'mute'.tr;

  /// "取消静音"
  static String get unmutee => 'unmutee'.tr;

  /// "没有可支持的应用"
  static String get no_supported_apps => 'no_supported_apps'.tr;

  /// "无权限访问"
  static String get no_permission => 'no_permission'.tr;

  /// "文件已失效"
  static String get file_expired => 'file_expired'.tr;

  /// "来自"
  static String get from => 'from'.tr;

  /// "扫描二维码"
  static String get scan_qr_code => 'scan_qr_code'.tr;

  /// "将二维码放入框内，即可自动扫描"
  static String get place_qr_code_in_frame_to_scan =>
      'place_qr_code_in_frame_to_scan'.tr;

  /// "转出 @coin"
  static String gettransfer_out$(String coin) =>
      'transfer_out'.tr.replaceAll("@coin", coin);

  /// "内部充币"
  static String get transfer_in => 'transfer_in'.tr;
  static String get discount_applied => 'discount_applied'.tr;

  /// "使用您的邮箱注册"
  static String get register_with_email => 'register_with_email'.tr;

  /// "速汇"
  static String get quickTransfer => 'quickTransfer'.tr;

  /// "我要汇出"
  static String get iWantToTransfer => 'iWantToTransfer'.tr;

  /// "限额"
  static String get limit => 'limit'.tr;

  /// "可汇"
  static String get transferable => 'transferable'.tr;

  /// "去划转"
  static String get goToTransfer => 'goToTransfer'.tr;

  /// "我将获得"
  static String get iWillReceive => 'iWillReceive'.tr;

  /// "收款账号"
  static String get recipientAccount => 'recipientAccount'.tr;

  /// "收款人姓名"
  static String get recipientName => 'recipientName'.tr;

  /// "银行名称"
  static String get bankName => 'bankName'.tr;

  /// "卡号"
  static String get cardNumber => 'cardNumber'.tr;

  /// "合计"
  static String get total => 'total'.tr;

  /// "确定汇出"
  static String get confirmTransfer => 'confirmTransfer'.tr;

  /// "速汇单已生成，处理中…"
  static String get moneyOrderGenerated => 'moneyOrderGenerated'.tr;

  /// "款项已转入指定账户，请查收"
  static String get fundsTransferred => 'fundsTransferred'.tr;

  /// "速汇结束"
  static String get moneyOrderCompleted => 'moneyOrderCompleted'.tr;

  /// "预计完成时间：@time"
  static String getestimatedCompletionTime$(String time) =>
      'estimatedCompletionTime'.tr.replaceAll("@time", time);

  /// "转账时间：@time"
  static String gettransferTime$(String time) =>
      'transferTime'.tr.replaceAll("@time", time);

  /// "收款信息"
  static String get recipientInfo => 'recipientInfo'.tr;

  /// "户主"
  static String get accountHolder => 'accountHolder'.tr;

  /// "银行"
  static String get bank => 'bank'.tr;

  /// "汇单信息"
  static String get moneyOrderInfo => 'moneyOrderInfo'.tr;

  /// "汇单号"
  static String get moneyOrderNumber => 'moneyOrderNumber'.tr;

  /// "汇单状态"
  static String get moneyOrderStatus => 'moneyOrderStatus'.tr;

  /// "发起时间"
  static String get initiationTime => 'initiationTime'.tr;

  /// "汇率"
  static String get exchangeRate => 'exchangeRate'.tr;

  /// "总金额"
  static String get totalAmount => 'totalAmount'.tr;

  /// "联系客服"
  static String get contactCustomerService => 'contactCustomerService'.tr;

  /// "我已收款"
  static String get iHaveReceived => 'iHaveReceived'.tr;

  /// "再汇一单"
  static String get sendAnotherOrder => 'sendAnotherOrder'.tr;

  /// "待付款"
  static String get pendingPayment => 'pendingPayment'.tr;

  /// "待确认"
  static String get pendingConfirmation => 'pendingConfirmation'.tr;

  /// "请在设置中允许%s权限。"
  static String get permissionDeniedHint => 'permissionDeniedHint'.tr;

  /// "权限被拒绝"
  static String get permissionDeniedTitle => 'permissionDeniedTitle'.tr;

  /// "外部存储"
  static String get externalStorage => 'externalStorage'.tr;

  /// "相机"
  static String get camera => 'camera'.tr;

  /// "相册"
  static String get gallery => 'gallery'.tr;

  /// "听筒播放"
  static String get play_on_ear => 'play_on_ear'.tr;

  /// "扬声器播放"
  static String get turn_on_speaker => 'turn_on_speaker'.tr;

  /// "用户正忙，请稍后再试！"
  static String get user_busy => 'user_busy'.tr;

  /// "QQLink聊天消息"
  static String get qq_link_chat => 'qq_link_chat'.tr;

  /// "来自QQlink的信息"
  static String get from_qqlink => 'from_qqlink'.tr;

  /// "您收到了一条新消息"
  static String get new_message => 'new_message'.tr;

  /// "自启动"
  static String get auto_start => 'auto_start'.tr;

  /// "按照步骤打开自启动"
  static String get enable_auto_start_steps => 'enable_auto_start_steps'.tr;

  /// "电池优化"
  static String get battery_optimization => 'battery_optimization'.tr;

  /// "为了确保及时接收消息，请关闭电池优化"
  static String get disable_battery_optimization =>
      'disable_battery_optimization'.tr;

  /// "全部成员已读"
  static String get all_members_read => 'all_members_read'.tr;

  /// "全部成员未读"
  static String get all_members_unread => 'all_members_unread'.tr;

  /// "删除选定的消息？"
  static String get delete_selected_message => 'delete_selected_message'.tr;

  /// "为我和@user删除"
  static String getdelete_for_me_and_user$(String user) =>
      'delete_for_me_and_user'.tr.replaceAll("@user", user);

  /// "此操作无法撤销"
  static String get action_cant_undone => 'action_cant_undone'.tr;

  /// "为所有成员删除"
  static String get delete_for_all_members => 'delete_for_all_members'.tr;

  /// "允许直接聊天"
  static String get allow_direct_chat => 'allow_direct_chat'.tr;

  /// "检查更新失败，请稍后重试"
  static String get check_update_failed => 'check_update_failed'.tr;

  /// "群号和二维码"
  static String get group_number_and_qr_code => 'group_number_and_qr_code'.tr;

  /// "扫描下方二维码以将我添加到群组"
  static String get qrcodeHintGroup => 'qrcodeHintGroup'.tr;

  static String get biometricAuthenticationInProgress =>
      'biometric_authentication_in_progress'.tr;

  static String get enter6DigitPassword => 'enter_6_digit_password'.tr;

  static String get remainingAttempts => 'remaining_attempts'.tr;

  static String get authenticatingIdentity => 'authenticating_identity'.tr;

  static String get usePasswordUnlock => 'use_password_unlock'.tr;

  static String get passwordErrorRetry => 'password_error_retry'.tr;

  static String get biometricAuthFailed => 'biometric_auth_failed'.tr;

  static String get appStartupUnlock => 'app_startup_unlock'.tr;

  static String get unlockVerification => 'unlock_verification'.tr;

  static String get pleaseSet6DigitPassword => 'please_set_6_digit_password'.tr;

  static String get pleaseConfirmPasswordAgain =>
      'please_confirm_password_again'.tr;

  static String get passwordMismatchRetry => 'password_mismatch_retry'.tr;

  static String get biometricDisabled => 'biometric_disabled'.tr;

  static String get biometricEnabled => 'biometric_enabled'.tr;

  static String get passwordLockDisabled => 'password_lock_disabled'.tr;

  static String get passwordLockSet => 'password_lock_set'.tr;

  static String get twoFAConvenientSelfCustodySocialRecovery =>
      '2fa_convenient_self_custody_social_recovery'.tr;

  static String get twoFAPrivacySelfCustodySocialRecovery =>
      '2fa_privacy_self_custody_social_recovery'.tr;

  static String get alreadyHaveAccount => 'already_have_account'.tr;

  static String get createMnemonic => 'create_mnemonic'.tr;

  static String get createMnemonic12WordsQQLink =>
      'create_mnemonic_12_words_qqlink'.tr;

  static String get generatedAccountInfoWalletAddress =>
      'generated_account_info_wallet_address'.tr;

  static String get createMnemonicBtn => 'create'.tr;

  static String get mnemonicWalletCreationFailed => 'wallet_creation_failed'.tr;

  static String get backupMnemonic => 'backup_mnemonic'.tr;

  static String get importantNotice => 'important_notice'.tr;

  static String get mnemonicSecurityNotice => 'mnemonic_security_notice'.tr;

  static String get yourMnemonic => 'your_mnemonic'.tr;

  static String get copyMnemonicPhrase => 'copy_mnemonic_phrase'.tr;

  static String get showMnemonic => 'show_mnemonic'.tr;

  static String get hideMnemonic => 'hide_mnemonic'.tr;

  static String get clickShowMnemonicToView => 'click_show_mnemonic_to_view'.tr;

  static String get iHaveBackedUpSafely => 'i_have_backed_up_safely'.tr;

  static String get confirmClose => 'confirm_close'.tr;

  static String get backupMnemonicNotice => 'backup_mnemonic_notice'.tr;

  static String get mnemonicCopiedToClipboard =>
      'mnemonic_copied_to_clipboard'.tr;

  static String get pleaseShowMnemonicFirst => 'please_show_mnemonic_first'.tr;

  static String get transferMoney => 'transfer_money'.tr;

  static String get collectMoney => 'collect_money'.tr;

  static String get cashOut => 'cash_out'.tr;

  static String get transactionHistory => 'transaction_history'.tr;

  static String get notYetOpen => 'not_yet_open'.tr;

  static String get cryptoExchangeDescription =>
      'crypto_exchange_description'.tr;

  // 添加新的钱包相关字符串
  static String get inputLoginPassword => "inputLoginPassword".tr;
  static String get pleaseWait => "pleaseWait".tr;
  static String get passwordIncorrectRetry => "passwordIncorrectRetry".tr;
  static String get mnemonicLogin => "mnemonicLogin".tr;
  static String get enterTwelveMnemonicWords => "enterTwelveMnemonicWords".tr;
  static String get mnemonicInputLabel => "mnemonicInputLabel".tr;
  static String get pasteMnemonicSuccess => "pasteMnemonicSuccess".tr;
  static String get clipboardEmpty => "clipboardEmpty".tr;
  static String get clearMnemonicSuccess => "clearMnemonicSuccess".tr;
  static String get enterCompleteTwelveMnemonicWords =>
      "enterCompleteTwelveMnemonicWords".tr;
  static String get mnemonicInvalidOrNetworkError =>
      "mnemonicInvalidOrNetworkError".tr;
  static String get mnemonicFormatInvalid => "mnemonicFormatInvalid".tr;
  static String get importMnemonicFailed => "importMnemonicFailed".tr;
  static String get getWalletAddressFailed => "getWalletAddressFailed".tr;
  static String get showLoginPasswordInput => "showLoginPasswordInput".tr;
  static String get startLoginFlow => "startLoginFlow".tr;
  static String get loginApiCallSuccess => "loginApiCallSuccess".tr;
  static String get imLoginSuccessPrepareJump => "imLoginSuccessPrepareJump".tr;
  static String get loginSuccessful => "loginSuccessful".tr;
  static String get loginFailed => "loginFailed".tr;
  static String get startRegistrationFlow => "startRegistrationFlow".tr;
  static String get registrationSuccessful => "registrationSuccessful".tr;
  static String get mnemonicInvalid => "mnemonicInvalid".tr;
  static String get generateTronAddressFromMnemonic =>
      "generateTronAddressFromMnemonic".tr;
  static String get checkAddressExistResult => "checkAddressExistResult".tr;
  static String get addressExistsEnterLogin => "addressExistsEnterLogin".tr;
  static String get addressNotExistEnterRegistration =>
      "addressNotExistEnterRegistration".tr;
  static String get mnemonicAccountExistsPleaseLogin =>
      "mnemonicAccountExistsPleaseLogin".tr;
  static String get accountExists => "accountExists".tr;
  static String get importMnemonic => "importMnemonic".tr;
  static String get enterYourTwelveMnemonicWords =>
      "enterYourTwelveMnemonicWords".tr;
  static String get enterMnemonicInOrder => "enterMnemonicInOrder".tr;
  static String get enterMnemonicSeparatedBySpaces =>
      "enterMnemonicSeparatedBySpaces".tr;
  static String get importWallet => "importWallet".tr;
  static String get walletImportSuccess => "walletImportSuccess".tr;
  static String get yourName => "yourName".tr;
  static String get passwordSetFailed => "passwordSetFailed".tr;
  static String get setWalletPassword => "setWalletPassword".tr;
  static String get walletImportFailed => "walletImportFailed".tr;
  static String get cannotGetTronAddress => "cannotGetTronAddress".tr;
  static String get importMnemonicWalletFailed =>
      "importMnemonicWalletFailed".tr;
  static String get gotTronAddress => "gotTronAddress".tr;
  static String get getTronAddressFailed => "getTronAddressFailed".tr;
  static String get preparingRegister => "preparingRegister".tr;
  static String get defaultUser => "defaultUser".tr;
  static String get registerSuccess => "registerSuccess".tr;
  static String get preparingToJumpToHomePage => "preparingToJumpToHomePage".tr;
  static String get registrationFailed => "registrationFailed".tr;
  static String get tronAddressInvalid => "tronAddressInvalid".tr;
  static String get parameterError => "parameterError".tr;
  static String get registerApiCallFailed => "registerApiCallFailed".tr;
  static String get cannotGetMnemonic => "cannotGetMnemonic".tr;
  static String get createMnemonicWalletFailed =>
      "createMnemonicWalletFailed".tr;
  static String get startCreatingMnemonicWallet =>
      "startCreatingMnemonicWallet".tr;
  static String get preparingToReturnToCallback =>
      "preparingToReturnToCallback".tr;

  // 节点切换相关字符串
  static String get nodeSwitching => "nodeSwitching".tr;
  static String get manualSpeedTest => "manualSpeedTest".tr;
  static String get speedTestTime => "speedTestTime".tr;
  static String get notTested => "notTested".tr;
  static String get node => "node".tr;
  static String get normal => "normal".tr;
  static String get abnormal => "abnormal".tr;
  static String get networkIssueDescription => "networkIssueDescription".tr;
  static String get testEnvironment => "testEnvironment".tr;
  static String get productionEnvironment => "productionEnvironment".tr;
  static String get switchEnvironment => "switchEnvironment".tr;
  static String get tokenExpired => "tokenExpired".tr;
  static String get tokenExpiredDescription => "tokenExpiredDescription".tr;

  // 钱包相关
  static String get custodyWallet => "custodyWallet".tr;
  static String get qqLink => "qqLink".tr;
  static String get creditCard => "creditCard".tr;
  static String get blockchain => "blockchain".tr;
  static String get cryptoWallet => "cryptoWallet".tr;
  static String get walletName => "walletName".tr;
  static String get userIdNotAvailable => "userIdNotAvailable".tr;
  static String get qqLinkIdNotAvailable => "qqLinkIdNotAvailable".tr;
  static String get switchWallet => "switchWallet".tr;
  static String get pleaseSelectWallet => "pleaseSelectWallet".tr;
  static String get walletNoAssets => "walletNoAssets".tr;
  static String get sendFunctionUnavailable => "sendFunctionUnavailable".tr;
  static String get receiveFunctionUnavailable =>
      "receiveFunctionUnavailable".tr;
  static String get selectCoinFailed => "selectCoinFailed".tr;
  static String get noSupportedCoins => "noSupportedCoins".tr;
  static String get noCoins => "noCoins".tr;
  static String get noCoinsInWallet => "noCoinsInWallet".tr;
  static String get insufficientBalance => "insufficientBalance".tr;

  /// "创建账户"
  static String get create_account => 'create_account'.tr;

  /// "知道了"
  static String get got_it => 'got_it'.tr;

  /// "允许陌生人消息"
  static String get allow_stranger_messages => 'allow_stranger_messages'.tr;

  /// "扫描您的指纹（或面部或其他）以进行身份验证"
  static String get scan_biometric => 'scan_biometric'.tr;

  /// "不，谢谢"
  static String get no_thanks => 'no_thanks'.tr;

  /// "未能识别。再试一次。"
  static String get not_recognized => 'not_recognized'.tr;

  /// "验证身份"
  static String get verify_identity => 'verify_identity'.tr;

  /// "需要身份验证"
  static String get authentication_required => 'authentication_required'.tr;

  /// "您的设备上未设置生物认证。去设置 > 安全以添加生物识别身份验证。"
  static String get biometric_not_set => 'biometric_not_set'.tr;

  /// "前往设置"
  static String get go_to_settings => 'go_to_settings'.tr;

  /// "需要设备凭据"
  static String get device_credentials_required =>
      'device_credentials_required'.tr;

  /// "您的设备上未设置生物认证。请启用手机上的Touch ID或Face ID。"
  static String get biometric_not_set_touch_face =>
      'biometric_not_set_touch_face'.tr;

  /// "生物认证被禁用。请锁定和解锁您的屏幕以启用它。"
  static String get biometric_disabled_lock_screen =>
      'biometric_disabled_lock_screen'.tr;
}
