import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart'
    hide NotificationVisibility;
import 'package:image_picker/image_picker.dart';
import 'package:telsi_app/l10n/app_localizations.dart';
import 'dart:io';
import '../notification_service.dart';
import 'map_screen.dart';

const String agoraAppId = 'f988158d081d4b94b116226cfc81141f';

class ChannelScreen extends StatefulWidget {
  final String channelId;
  final String channelName;

  const ChannelScreen({
    super.key,
    required this.channelId,
    required this.channelName,
  });

  @override
  State<ChannelScreen> createState() => _ChannelScreenState();
}

class _ChannelScreenState extends State<ChannelScreen> {
  RtcEngine? _engine;
  bool _isTalking = false;
  bool _isMuted = false;
  bool _isTelsiMode = false;
  bool _isEmergency = false;
  bool _isProcessing = false;
  List<Map<String, dynamic>> _members = [];
  final AudioPlayer _pttPlayer = AudioPlayer();
  final AudioPlayer _alarmPlayer = AudioPlayer();
  final TextEditingController _nicknameController = TextEditingController();
  String? _channelCreatedBy;
  String? _myName;
  String? _myPhotoUrl;
  String? _emergencyUserId;

  @override
  void initState() {
    super.initState();
    _initForegroundTask();
    _initAgora();
    _loadChannelInfo();
    _saveMyFcmToken();
    _listenEmergency();
    _listenMembers();
    _initOverlay();
  }

  Future<void> _initOverlay() async {
    final hasPermission = await FlutterOverlayWindow.isPermissionGranted();
    if (!hasPermission) {
      await FlutterOverlayWindow.requestPermission();
    }
    FlutterOverlayWindow.overlayListener.listen((data) {
      if (data == null || data is! Map) return;
      final action = data['action'];
      if (action == 'start_talking') _startTalking();
      if (action == 'stop_talking') _stopTalking();
      if (action == 'emergency') _toggleEmergency();
      if (action == 'open_app') {
        FlutterOverlayWindow.closeOverlay();
      }
    });
  }

  Future<void> _showOverlay() async {
    final hasPermission = await FlutterOverlayWindow.isPermissionGranted();
    if (!hasPermission) return;
    if (await FlutterOverlayWindow.isActive()) return;
    await FlutterOverlayWindow.showOverlay(
      enableDrag: true,
      overlayTitle: 'TelsiApp',
      overlayContent: 'Kanal aktif',
      flag: OverlayFlag.defaultFlag,
      visibility: NotificationVisibility.visibilityPublic,
      positionGravity: PositionGravity.auto,
      width: 220,
      height: 180,
    );
  }

  Future<void> _updateOverlay({
    String speakerName = '',
    bool isTalking = false,
    bool isEmergency = false,
  }) async {
    if (!await FlutterOverlayWindow.isActive()) return;
    await FlutterOverlayWindow.shareData({
      'speakerName': speakerName,
      'isTalking': isTalking,
      'isEmergency': isEmergency,
    });
  }

  void _initForegroundTask() {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'telsi_foreground',
        channelName: 'TelsiApp Telsiz',
        channelDescription: 'Telsiz modu arka planda çalışıyor',
        channelImportance: NotificationChannelImportance.HIGH,
        priority: NotificationPriority.HIGH,
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: true,
        playSound: false,
      ),
      foregroundTaskOptions: ForegroundTaskOptions(
        eventAction: ForegroundTaskEventAction.repeat(5000),
        autoRunOnBoot: false,
        allowWakeLock: true,
        allowWifiLock: true,
      ),
    );
  }

  Future<void> _startForegroundService() async {
    if (await FlutterForegroundTask.isRunningService) return;
    await FlutterForegroundTask.startService(
      notificationTitle: 'TelsiApp — Telsiz Modu',
      notificationText: '📻 ${widget.channelName} kanalında dinliyorsunuz',
      callback: null,
    );
  }

  Future<void> _stopForegroundService() async {
    await FlutterForegroundTask.stopService();
  }

  Future<void> _saveMyFcmToken() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final token = await NotificationService.getToken();
    if (token == null) return;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .set({'fcmToken': token}, SetOptions(merge: true));
  }

  Future<void> _loadChannelInfo() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final doc = await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .get();
    setState(() => _channelCreatedBy = doc.data()?['createdBy']);
    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();
    setState(() {
      _myName = userDoc.data()?['name'] ?? 'Kullanıcı';
      _myPhotoUrl = userDoc.data()?['photoUrl'];
    });
  }

  void _showNicknameDialog() {
    _nicknameController.text = _myName ?? '';
    showDialog(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return AlertDialog(
          backgroundColor: const Color(0xFF1A1A1A),
          title: Text(
            l10n.changeName,
            style: const TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person, color: Color(0xFF1DB954), size: 48),
              const SizedBox(height: 16),
              TextField(
                controller: _nicknameController,
                style: const TextStyle(color: Colors.white),
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  hintText: l10n.nameHint,
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.person, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFF2A2A2A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child:
                  Text(l10n.cancel, style: const TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                final newName = _nicknameController.text.trim();
                if (newName.isEmpty) return;
                setState(() => _myName = newName);
                final user = FirebaseAuth.instance.currentUser;
                if (user != null) {
                  await FirebaseFirestore.instance
                      .collection('users')
                      .doc(user.uid)
                      .set({'name': newName}, SetOptions(merge: true));
                  await FirebaseFirestore.instance
                      .collection('channels')
                      .doc(widget.channelId)
                      .collection('members')
                      .doc(user.uid)
                      .set({'name': newName}, SetOptions(merge: true));
                }
                if (!context.mounted) return;
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.nameUpdated),
                    backgroundColor: const Color(0xFF1DB954),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1DB954),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child:
                  Text(l10n.save, style: const TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _listenEmergency() {
    FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .snapshots()
        .listen((snapshot) async {
      final data = snapshot.data();
      if (data == null) return;
      final emergencyUid = data['emergencyUid'];
      final user = FirebaseAuth.instance.currentUser;

      if (emergencyUid != null && emergencyUid != '') {
        if (!_isEmergency) {
          setState(() {
            _isEmergency = true;
            _emergencyUserId = emergencyUid;
          });
          await _updateOverlay(isEmergency: true);
          if (emergencyUid != user?.uid) {
            await _alarmPlayer.setReleaseMode(ReleaseMode.loop);
            await _alarmPlayer.play(AssetSource('sounds/alarm.mp3'));
            await _engine?.muteAllRemoteAudioStreams(false);
            await _engine?.adjustPlaybackSignalVolume(400);
          }
        }
      } else {
        if (_isEmergency) {
          setState(() {
            _isEmergency = false;
            _emergencyUserId = null;
          });
          await _updateOverlay(isEmergency: false);
          await _alarmPlayer.stop();
          await _engine?.adjustPlaybackSignalVolume(100);
          if (_isTalking) await _stopTalking();
        }
      }
    });
  }

  Future<void> _toggleEmergency() async {
    if (_isProcessing) return;
    _isProcessing = true;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _isProcessing = false;
      return;
    }

    if (!_isEmergency) {
      setState(() {
        _isEmergency = true;
        _isTalking = true;
        _emergencyUserId = user.uid;
      });
      await _engine?.muteLocalAudioStream(false);
      await _engine?.adjustRecordingSignalVolume(400);
      await _engine?.muteAllRemoteAudioStreams(false);
      await _updateOverlay(isEmergency: true);
      _processEmergencyStart(user.uid);
    } else {
      setState(() {
        _isEmergency = false;
        _isTalking = false;
        _emergencyUserId = null;
      });
      await _engine?.muteLocalAudioStream(true);
      await _engine?.adjustRecordingSignalVolume(100);
      await _alarmPlayer.stop();
      await _updateOverlay(isEmergency: false);
      _processEmergencyStop(user.uid);
    }

    _isProcessing = false;
  }

  Future<void> _processEmergencyStart(String userId) async {
    Position? position;
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        if (permission != LocationPermission.denied) {
          position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
            timeLimit: const Duration(seconds: 5),
          );
        }
      }
    } catch (e) {
      debugPrint('Konum alınamadı: $e');
    }

    await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .set({
      'emergencyUid': userId,
      'emergencyName': _myName,
      'emergencyAt': FieldValue.serverTimestamp(),
      if (position != null) 'emergencyLat': position.latitude,
      if (position != null) 'emergencyLng': position.longitude,
    }, SetOptions(merge: true));

    if (position != null) {
      await FirebaseFirestore.instance
          .collection('channels')
          .doc(widget.channelId)
          .collection('locations')
          .doc(userId)
          .set({
        'uid': userId,
        'name': '$_myName (ACİL)',
        'latitude': position.latitude,
        'longitude': position.longitude,
        'isEmergency': true,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }

    await _sendEmergencyNotification(position);
  }

  Future<void> _processEmergencyStop(String userId) async {
    await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .update({
      'emergencyUid': FieldValue.delete(),
      'emergencyName': FieldValue.delete(),
      'emergencyAt': FieldValue.delete(),
      'emergencyLat': FieldValue.delete(),
      'emergencyLng': FieldValue.delete(),
    });

    await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('locations')
        .doc(userId)
        .delete();
  }

  Future<void> _sendEmergencyNotification(Position? position) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final channelDoc = await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .get();
    final members = List<String>.from(channelDoc.data()?['members'] ?? []);
    for (final memberId in members) {
      if (memberId == user.uid) continue;
      final memberDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(memberId)
          .get();
      final token = memberDoc.data()?['fcmToken'];
      if (token == null) continue;

      String body = '$_myName tehlikede! ${widget.channelName} kanalı';
      if (position != null) {
        body +=
            '\nKonum: ${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}';
      }

      await FirebaseFirestore.instance.collection('notifications').add({
        'to': token,
        'title': 'ACİL DURUM!',
        'body': body,
        'channelId': widget.channelId,
        'channelName': widget.channelName,
        'isEmergency': true,
        if (position != null) 'lat': position.latitude,
        if (position != null) 'lng': position.longitude,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  Future<void> _initAgora() async {
    await [Permission.microphone].request();
    _engine = createAgoraRtcEngine();
    await _engine!.initialize(RtcEngineContext(appId: agoraAppId));
    await _engine!.enableAudio();
    await _engine!.setAudioProfile(
      profile: AudioProfileType.audioProfileDefault,
      scenario: AudioScenarioType.audioScenarioChatroom,
    );
    await _engine!.setDefaultAudioRouteToSpeakerphone(true);
    await _engine!.muteLocalAudioStream(true);
    _engine!.registerEventHandler(RtcEngineEventHandler(
      onJoinChannelSuccess: (connection, elapsed) {
        setState(() {});
        _addMember();
      },
    ));
    await _engine!.joinChannel(
      token: '',
      channelId: widget.channelId,
      uid: 0,
      options: const ChannelMediaOptions(
        channelProfile: ChannelProfileType.channelProfileCommunication,
        clientRoleType: ClientRoleType.clientRoleBroadcaster,
      ),
    );
  }

  Future<void> _addMember() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('members')
        .doc(user.uid)
        .set({
      'name': _myName ?? 'Kullanıcı',
      'uid': user.uid,
      'joinedAt': FieldValue.serverTimestamp(),
      'isTalking': false,
      if (_myPhotoUrl != null) 'photoUrl': _myPhotoUrl,
    });
  }

  Future<void> _removeMember() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('members')
        .doc(user.uid)
        .delete();
  }

  void _listenMembers() {
    FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('members')
        .snapshots()
        .listen((snapshot) {
      setState(() {
        _members = snapshot.docs.map((doc) => doc.data()).toList();
      });
    });
  }

  Future<void> _sendTalkingNotification() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final channelDoc = await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .get();
    final members = List<String>.from(channelDoc.data()?['members'] ?? []);
    for (final memberId in members) {
      if (memberId == user.uid) continue;
      final memberDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(memberId)
          .get();
      final token = memberDoc.data()?['fcmToken'];
      if (token == null) continue;
      await FirebaseFirestore.instance.collection('notifications').add({
        'to': token,
        'title': '📻 ${widget.channelName}',
        'body': '$_myName konuşuyor...',
        'channelId': widget.channelId,
        'channelName': widget.channelName,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  Future<void> _startTalking() async {
    if (_isMuted || _isEmergency) return;
    await _pttPlayer.play(AssetSource('sounds/ptt_start.mp3'));
    setState(() => _isTalking = true);
    await _engine?.muteLocalAudioStream(false);
    await _updateOverlay(speakerName: _myName ?? '', isTalking: true);
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('members')
        .doc(user.uid)
        .set({'isTalking': true}, SetOptions(merge: true));
    if (!_isTelsiMode) await _sendTalkingNotification();
  }

  Future<void> _stopTalking() async {
    if (!_isTalking || _isEmergency) return;
    setState(() => _isTalking = false);
    await _engine?.muteLocalAudioStream(true);
    await _pttPlayer.play(AssetSource('sounds/ptt_end.mp3'));
    await _updateOverlay(isTalking: false);
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('members')
        .doc(user.uid)
        .set({'isTalking': false}, SetOptions(merge: true));
  }

  Future<void> _toggleMute() async {
    setState(() => _isMuted = !_isMuted);
    if (_isMuted && _isTalking) await _stopTalking();
  }

  Future<void> _toggleTelsiMode(bool value) async {
    setState(() => _isTelsiMode = value);
    if (value) {
      await _startForegroundService();
      await _showOverlay();
    } else {
      await _stopForegroundService();
      await FlutterOverlayWindow.closeOverlay();
    }
  }

  Future<void> _deleteChannel() async {
    showDialog(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return AlertDialog(
          backgroundColor: const Color(0xFF1A1A1A),
          title: Text(l10n.deleteChannel,
              style: const TextStyle(color: Colors.white)),
          content: Text(
            l10n.deleteChannelConfirm,
            style: const TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child:
                  Text(l10n.cancel, style: const TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                final membersSnapshot = await FirebaseFirestore.instance
                    .collection('channels')
                    .doc(widget.channelId)
                    .collection('members')
                    .get();
                for (final doc in membersSnapshot.docs) {
                  await doc.reference.delete();
                }
                await FirebaseFirestore.instance
                    .collection('channels')
                    .doc(widget.channelId)
                    .delete();
                if (!mounted) return;
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(l10n.delete,
                  style: const TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Future<void> _leaveChannel() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    showDialog(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return AlertDialog(
          backgroundColor: const Color(0xFF1A1A1A),
          title: Text(l10n.leaveChannel,
              style: const TextStyle(color: Colors.white)),
          content: Text(
            l10n.leaveChannelConfirm,
            style: const TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child:
                  Text(l10n.cancel, style: const TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                await _stopForegroundService();
                await FlutterOverlayWindow.closeOverlay();
                await FirebaseFirestore.instance
                    .collection('channels')
                    .doc(widget.channelId)
                    .update({
                  'members': FieldValue.arrayRemove([user.uid]),
                });
                if (!mounted) return;
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child:
                  Text(l10n.leave, style: const TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _stopForegroundService();
    FlutterOverlayWindow.closeOverlay();
    _removeMember();
    _pttPlayer.dispose();
    _alarmPlayer.dispose();
    _nicknameController.dispose();
    _engine?.leaveChannel();
    _engine?.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final isOwner = user?.uid == _channelCreatedBy;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor:
          _isEmergency ? const Color(0xFF1A0000) : const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor:
            _isEmergency ? const Color(0xFF1A0000) : const Color(0xFF0A0A0A),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          _isEmergency ? l10n.emergency : widget.channelName,
          style: TextStyle(
            color: _isEmergency ? Colors.red : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.map, color: Colors.grey),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MapScreen(
                    channelId: widget.channelId,
                    channelName: widget.channelName,
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(
              _isMuted ? Icons.mic_off : Icons.mic,
              color: _isMuted ? Colors.red : Colors.grey,
            ),
            onPressed: _toggleMute,
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.grey),
            color: const Color(0xFF1A1A1A),
            onSelected: (value) {
              if (value == 'delete') _deleteChannel();
              if (value == 'leave') _leaveChannel();
              if (value == 'nickname') _showNicknameDialog();
            },
            itemBuilder: (context) {
              final l10n = AppLocalizations.of(context)!;
              return [
                PopupMenuItem(
                  value: 'nickname',
                  child: Row(
                    children: [
                      const Icon(Icons.person,
                          color: Color(0xFF1DB954), size: 20),
                      const SizedBox(width: 8),
                      Text(l10n.changeName,
                          style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                if (isOwner)
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        const Icon(Icons.delete, color: Colors.red, size: 20),
                        const SizedBox(width: 8),
                        Text(l10n.deleteChannel,
                            style: const TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                if (!isOwner)
                  PopupMenuItem(
                    value: 'leave',
                    child: Row(
                      children: [
                        const Icon(Icons.exit_to_app,
                            color: Colors.orange, size: 20),
                        const SizedBox(width: 8),
                        Text(l10n.leaveChannel,
                            style: const TextStyle(color: Colors.orange)),
                      ],
                    ),
                  ),
              ];
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              if (_isEmergency)
                Container(
                  width: double.infinity,
                  color: Colors.red.shade800,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _emergencyUserId == user?.uid
                            ? l10n.emergencyMode
                            : l10n.emergencyAlarm,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      if (_emergencyUserId != user?.uid)
                        TextButton.icon(
                          onPressed: () async {
                            await _alarmPlayer.stop();
                            setState(() => _isEmergency = false);
                          },
                          icon: const Icon(Icons.volume_off,
                              color: Colors.white, size: 16),
                          label: Text(
                            l10n.silenceAlarm,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12),
                          ),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.red.shade900,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                          ),
                        ),
                    ],
                  ),
                ),
              if (!_isEmergency)
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _toggleTelsiMode(false),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: !_isTelsiMode
                                  ? const Color(0xFF1DB954)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.notifications,
                                    size: 16,
                                    color: !_isTelsiMode
                                        ? Colors.white
                                        : Colors.grey),
                                const SizedBox(width: 6),
                                Text(
                                  l10n.notificationMode,
                                  style: TextStyle(
                                    color: !_isTelsiMode
                                        ? Colors.white
                                        : Colors.grey,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _toggleTelsiMode(true),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: _isTelsiMode
                                  ? const Color(0xFF1DB954)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.settings_input_antenna,
                                    size: 16,
                                    color: _isTelsiMode
                                        ? Colors.white
                                        : Colors.grey),
                                const SizedBox(width: 6),
                                Text(
                                  l10n.walkyTalkyMode,
                                  style: TextStyle(
                                    color: _isTelsiMode
                                        ? Colors.white
                                        : Colors.grey,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              if (!_isEmergency)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    _isTelsiMode
                        ? '📻 ${l10n.walkyTalkyModeDesc}'
                        : '🔔 ${l10n.notificationModeDesc}',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ),
              Expanded(child: _buildMembersList()),
              _buildPTTButton(),
            ],
          ),
          Positioned(
            left: 0,
            top: 100,
            bottom: 100,
            child: GestureDetector(
              onTapDown: (_) => _toggleEmergency(),
              child: Container(
                width: 44,
                decoration: BoxDecoration(
                  color: _isEmergency ? Colors.red.shade900 : Colors.red,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isEmergency ? Icons.cancel : Icons.warning,
                      color: Colors.white,
                      size: 22,
                    ),
                    const SizedBox(height: 8),
                    RotatedBox(
                      quarterTurns: 3,
                      child: Text(
                        _isEmergency ? l10n.emergencyCancel : l10n.emergency,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMembersList() {
    final l10n = AppLocalizations.of(context)!;
    if (_members.isEmpty) {
      return Center(
        child: Text(
          l10n.noMembersInChannel,
          style: const TextStyle(color: Colors.grey),
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(56, 16, 16, 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.9,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: _members.length,
      itemBuilder: (context, index) {
        final member = _members[index];
        final isTalking = member['isTalking'] ?? false;
        final photoUrl = member['photoUrl'];
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isTalking ? const Color(0xFF1DB954) : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  if (isTalking)
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF1DB954).withOpacity(0.3),
                      ),
                    ),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFF1DB954).withOpacity(0.2),
                    backgroundImage:
                        photoUrl != null ? NetworkImage(photoUrl) : null,
                    child: photoUrl == null
                        ? Text(
                            (member['name'] ?? 'K')[0].toUpperCase(),
                            style: const TextStyle(
                              color: Color(0xFF1DB954),
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          )
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                member['name'] ?? 'Kullanıcı',
                style: const TextStyle(color: Colors.white, fontSize: 12),
                overflow: TextOverflow.ellipsis,
              ),
              if (isTalking)
                Text(
                  l10n.isSpeaking,
                  style: const TextStyle(
                    color: Color(0xFF1DB954),
                    fontSize: 10,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPTTButton() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.fromLTRB(32, 16, 32, 24),
      child: Column(
        children: [
          GestureDetector(
            onTapDown: (_) => _startTalking(),
            onTapUp: (_) => _stopTalking(),
            onTapCancel: () => _stopTalking(),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: _isTalking ? 130 : 110,
              height: _isTalking ? 130 : 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _isEmergency
                    ? Colors.grey.shade800
                    : _isMuted
                        ? Colors.grey.shade800
                        : _isTalking
                            ? const Color(0xFF1DB954)
                            : const Color(0xFF1DB954).withOpacity(0.3),
                boxShadow: _isTalking && !_isEmergency
                    ? [
                        BoxShadow(
                          color: const Color(0xFF1DB954).withOpacity(0.5),
                          blurRadius: 30,
                          spreadRadius: 10,
                        )
                      ]
                    : [],
              ),
              child: Icon(
                _isMuted ? Icons.mic_off : Icons.mic,
                size: 48,
                color: _isEmergency ? Colors.grey : Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _isEmergency
                ? l10n.emergencyActive
                : _isMuted
                    ? l10n.muted
                    : _isTalking
                        ? l10n.talking
                        : l10n.pushToTalk,
            style: TextStyle(
              color: _isEmergency
                  ? Colors.red
                  : _isTalking
                      ? const Color(0xFF1DB954)
                      : Colors.grey,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
