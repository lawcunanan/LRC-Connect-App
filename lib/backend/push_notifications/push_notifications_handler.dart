import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.white,
          child: Center(
            child: Image.asset(
              'assets/images/logo.png',
              width: MediaQuery.sizeOf(context).width * 0.5,
              fit: BoxFit.contain,
            ),
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'signinPAGE': ParameterData.none(),
  'libraryDetailsPAGE': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'profileDetailsPAGE': (data) async => ParameterData(
        allParams: {
          'usReference': getParameter<DocumentReference>(data, 'usReference'),
        },
      ),
  'homePAGE': ParameterData.none(),
  'materialslistPAGE': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
          'mtRefernce': getParameter<DocumentReference>(data, 'mtRefernce'),
          'shReference': getParameter<DocumentReference>(data, 'shReference'),
          'search': getParameter<bool>(data, 'search'),
          'shQr': getParameter<String>(data, 'shQr'),
        },
      ),
  'discussionDetailsPAGE': (data) async => ParameterData(
        allParams: {
          'drReference': getParameter<DocumentReference>(data, 'drReference'),
        },
      ),
  'computerDetailsPAGE': (data) async => ParameterData(
        allParams: {
          'coReference': getParameter<DocumentReference>(data, 'coReference'),
        },
      ),
  'materialDetailsPAGE': (data) async => ParameterData(
        allParams: {
          'maReference': getParameter<DocumentReference>(data, 'maReference'),
        },
      ),
  'reservationPAGE': (data) async => ParameterData(
        allParams: {
          'maDetails': await getDocumentParameter<MaterialRecord>(
              data, 'maDetails', MaterialRecord.fromSnapshot),
          'drDetails': await getDocumentParameter<DiscussionroomsRecord>(
              data, 'drDetails', DiscussionroomsRecord.fromSnapshot),
          'coDetails': await getDocumentParameter<ComputersRecord>(
              data, 'coDetails', ComputersRecord.fromSnapshot),
          'usReference': getParameter<DocumentReference>(data, 'usReference'),
          'usType': getParameter<String>(data, 'usType'),
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'recieptPAGE': (data) async => ParameterData(
        allParams: {
          'trReference': getParameter<DocumentReference>(data, 'trReference'),
        },
      ),
  'menuPAGE': ParameterData.none(),
  'qrcodePAGE': (data) async => ParameterData(
        allParams: {
          'code': getParameter<String>(data, 'code'),
        },
      ),
  'accountListPAGE': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
          'type': getParameter<String>(data, 'type'),
          'usType': getParameter<String>(data, 'usType'),
        },
      ),
  'authPage': ParameterData.none(),
  'barcodePAGE': (data) async => ParameterData(
        allParams: {
          'code': getParameter<String>(data, 'code'),
        },
      ),
  'audioPage': (data) async => ParameterData(
        allParams: {
          'maReference': getParameter<DocumentReference>(data, 'maReference'),
          'trQr': getParameter<String>(data, 'trQr'),
        },
      ),
  'pdfPage': (data) async => ParameterData(
        allParams: {
          'maReference': getParameter<DocumentReference>(data, 'maReference'),
          'trQr': getParameter<String>(data, 'trQr'),
        },
      ),
  'aiGeneralPage': (data) async => ParameterData(
        allParams: {
          'paramMessage': getParameter<String>(data, 'paramMessage'),
        },
      ),
  'aiPAGE': (data) async => ParameterData(
        allParams: {
          'liRefrence': getParameter<DocumentReference>(data, 'liRefrence'),
        },
      ),
  'aiReadingPage': (data) async => ParameterData(
        allParams: {
          'paramMessage': getParameter<String>(data, 'paramMessage'),
          'savedTag': getParameter<String>(data, 'savedTag'),
        },
      ),
  'aiResourcesPage': (data) async => ParameterData(
        allParams: {
          'paramMessage': getParameter<String>(data, 'paramMessage'),
          'maDetails': await getDocumentParameter<MaterialRecord>(
              data, 'maDetails', MaterialRecord.fromSnapshot),
          'drDetails': await getDocumentParameter<DiscussionroomsRecord>(
              data, 'drDetails', DiscussionroomsRecord.fromSnapshot),
          'coDetails': await getDocumentParameter<ComputersRecord>(
              data, 'coDetails', ComputersRecord.fromSnapshot),
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'transactionPAGE': (data) async => ParameterData(
        allParams: {
          'index': getParameter<int>(data, 'index'),
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
          'usReference': getParameter<DocumentReference>(data, 'usReference'),
        },
      ),
  'congressPAGE': ParameterData.none(),
  'congressDetailsPAGE': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'resourcesPAGE': (data) async => ParameterData(
        allParams: {
          'index': getParameter<int>(data, 'index'),
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'materialPAGE': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'branchesPAGE': ParameterData.none(),
  'NOTIF': ParameterData.none(),
  'patronSummaryPAGE': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'entryPage': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
          'usReference': getParameter<DocumentReference>(data, 'usReference'),
        },
      ),
  'currentUserPAGE': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'faqsPAGE': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'feedbackPAGE': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'privacyPAGE': ParameterData.none(),
  'termsPAGE': ParameterData.none(),
  'aboutPAGE': ParameterData.none(),
  'newsAnnouncePAGE': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'superadminPAGE': ParameterData.none(),
  'audittrailPage': (data) async => ParameterData(
        allParams: {
          'liReference': getParameter<DocumentReference>(data, 'liReference'),
        },
      ),
  'libraryPage': ParameterData.none(),
  'websitePAGE': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
