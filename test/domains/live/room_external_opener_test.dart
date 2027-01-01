import 'package:flutter_test/flutter_test.dart';
import 'package:pure_live/core/models/live_room.dart';
import 'package:pure_live/domains/live/presentation/playback/services/room_external_opener.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const roomId = '123456';
  const expected = <String, String>{
    'acfun': 'https://live.acfun.cn/live/$roomId',
    'bilibili': 'https://live.bilibili.com/$roomId',
    'cc': 'https://cc.163.com/$roomId',
    'douyu': 'https://www.douyu.com/$roomId',
    'huya': 'https://www.huya.com/$roomId',
    'kuaishou': 'https://live.kuaishou.com/u/$roomId',
    'missevan': 'https://fm.missevan.com/live/$roomId',
    'picarto': 'https://picarto.tv/$roomId',
    'soop': 'https://play.sooplive.co.kr/$roomId',
    'twitcasting': 'https://twitcasting.tv/$roomId',
    'twitch': 'https://www.twitch.tv/$roomId',
  };

  for (final entry in expected.entries) {
    test('${entry.key}: external link uses the actual room id', () {
      final room = LiveRoom(roomId: roomId, platform: entry.key);
      expect(RoomExternalOpener.resolve(entry.key, room)?.web, entry.value);
    });

    test('${entry.key}: invalid room ids are unavailable', () {
      for (final invalid in [null, '', ' ', '..', 'a/b', 'a?b', 'a%2Fb']) {
        final room = LiveRoom(roomId: invalid, platform: entry.key);
        expect(RoomExternalOpener.resolve(entry.key, room), isNull);
      }
    });
  }

  test('desktop opens the official page; Android falls back from native URL', () async {
    final room = LiveRoom(roomId: roomId, platform: 'bilibili');
    final launches = <String>[];
    expect(
      await RoomExternalOpener.open(
        site: 'bilibili',
        liveroom: room,
        android: false,
        launch: (url) async {
          launches.add(url);
          return true;
        },
      ),
      RoomExternalOpenResult.opened,
    );
    expect(launches, ['https://live.bilibili.com/$roomId']);
    launches.clear();

    expect(
      await RoomExternalOpener.open(
        site: 'bilibili',
        liveroom: room,
        android: true,
        launch: (url) async {
          launches.add(url);
          return url.startsWith('https://');
        },
      ),
      RoomExternalOpenResult.opened,
    );
    expect(launches, ['bilibili://live/$roomId', 'https://live.bilibili.com/$roomId']);
  });
}
