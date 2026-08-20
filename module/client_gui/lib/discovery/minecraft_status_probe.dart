import 'dart:async';
import 'dart:convert';
import 'dart:io';

class MinecraftServerStatus {
  final String versionName;
  final int protocolVersion;
  final int onlinePlayers;
  final int maxPlayers;
  final String? description;

  const MinecraftServerStatus({
    required this.versionName,
    required this.protocolVersion,
    required this.onlinePlayers,
    required this.maxPlayers,
    required this.description,
  });

  String get summary => '$versionName | $onlinePlayers/$maxPlayers';
}

class MinecraftStatusProbeResult {
  final MinecraftServerStatus? status;
  final String? error;

  const MinecraftStatusProbeResult._({this.status, this.error});

  const MinecraftStatusProbeResult.success(MinecraftServerStatus status) : this._(status: status);

  const MinecraftStatusProbeResult.failure(String error) : this._(error: error);

  bool get isSuccess => status != null;
}

class MinecraftStatusProbe {
  const MinecraftStatusProbe();

  Future<MinecraftStatusProbeResult> probeJavaStatus({
    required int port,
    Duration connectTimeout = const Duration(milliseconds: 500),
    Duration responseTimeout = const Duration(milliseconds: 1200),
  }) async {
    Socket? socket;

    try {
      socket = await Socket.connect('127.0.0.1', port, timeout: connectTimeout);

      final handshakePayload = <int>[
        ..._encodeVarInt(0),
        ..._encodeVarInt(754),
        ..._encodeString('127.0.0.1'),
        ..._encodeUnsignedShort(port),
        ..._encodeVarInt(1),
      ];

      socket.add([..._encodeVarInt(handshakePayload.length), ...handshakePayload]);
      socket.add(const [0x01, 0x00]);
      await socket.flush();

      final statusJson = await _readStatusJson(socket, timeout: responseTimeout);
      final status = _parseStatus(statusJson);
      return MinecraftStatusProbeResult.success(status);
    } on TimeoutException {
      return const MinecraftStatusProbeResult.failure('Ping timeout');
    } catch (e) {
      return MinecraftStatusProbeResult.failure(e.toString());
    } finally {
      socket?.destroy();
    }
  }

  Future<String> _readStatusJson(Socket socket, {required Duration timeout}) {
    final completer = Completer<String>();
    final buffer = <int>[];

    late StreamSubscription<List<int>> subscription;
    Timer? timer;

    void completeError(String error) {
      if (completer.isCompleted) {
        return;
      }
      completer.completeError(Exception(error));
    }

    timer = Timer(timeout, () {
      completeError('응답 타임아웃');
    });

    subscription = socket.listen(
      (chunk) {
        buffer.addAll(chunk);
        final json = _tryParseStatusJson(buffer);
        if (json == null || completer.isCompleted) {
          return;
        }
        completer.complete(json);
      },
      onError: (Object error) => completeError('수신 오류: $error'),
      onDone: () {
        if (!completer.isCompleted) {
          completeError('연결이 먼저 종료되었습니다.');
        }
      },
      cancelOnError: true,
    );

    return completer.future.whenComplete(() async {
      timer?.cancel();
      await subscription.cancel();
    });
  }

  String? _tryParseStatusJson(List<int> bytes) {
    final packetLength = _tryReadVarInt(bytes, 0);
    if (packetLength == null) {
      return null;
    }

    final frameOffset = packetLength.bytesRead;
    final frameLength = packetLength.value;
    if (bytes.length < frameOffset + frameLength) {
      return null;
    }

    final frame = bytes.sublist(frameOffset, frameOffset + frameLength);

    final packetId = _tryReadVarInt(frame, 0);
    if (packetId == null || packetId.value != 0) {
      return null;
    }

    final jsonLength = _tryReadVarInt(frame, packetId.bytesRead);
    if (jsonLength == null) {
      return null;
    }

    final jsonStart = packetId.bytesRead + jsonLength.bytesRead;
    final jsonEnd = jsonStart + jsonLength.value;
    if (frame.length < jsonEnd) {
      return null;
    }

    return utf8.decode(frame.sublist(jsonStart, jsonEnd));
  }

  MinecraftServerStatus _parseStatus(String statusJson) {
    final map = jsonDecode(statusJson);
    if (map is! Map<String, dynamic>) {
      throw const FormatException('Invalid status payload');
    }

    final versionMap = map['version'] as Map<String, dynamic>?;
    final playersMap = map['players'] as Map<String, dynamic>?;

    final versionName = versionMap?['name']?.toString() ?? 'unknown';
    final protocolVersion = _toInt(versionMap?['protocol']) ?? -1;
    final onlinePlayers = _toInt(playersMap?['online']) ?? 0;
    final maxPlayers = _toInt(playersMap?['max']) ?? 0;
    final description = _extractDescription(map['description']);

    return MinecraftServerStatus(
      versionName: versionName,
      protocolVersion: protocolVersion,
      onlinePlayers: onlinePlayers,
      maxPlayers: maxPlayers,
      description: description,
    );
  }

  int? _toInt(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    return int.tryParse(value?.toString() ?? '');
  }

  String? _extractDescription(Object? description) {
    if (description == null) {
      return null;
    }

    if (description is String) {
      return description;
    }

    if (description is Map<String, dynamic>) {
      final text = description['text'];
      if (text is String && text.trim().isNotEmpty) {
        return text;
      }

      final extra = description['extra'];
      if (extra is List) {
        final values = extra.whereType<Map>().map((entry) => entry['text']).whereType<String>().join('');
        if (values.isNotEmpty) {
          return values;
        }
      }
    }

    return description.toString();
  }

  List<int> _encodeString(String value) {
    final bytes = utf8.encode(value);
    return [..._encodeVarInt(bytes.length), ...bytes];
  }

  List<int> _encodeUnsignedShort(int value) {
    return [(value >> 8) & 0xff, value & 0xff];
  }

  List<int> _encodeVarInt(int value) {
    final result = <int>[];
    var current = value;

    while (true) {
      var temp = current & 0x7f;
      current >>= 7;
      if (current != 0) {
        temp |= 0x80;
      }
      result.add(temp);
      if (current == 0) {
        break;
      }
    }

    return result;
  }

  _VarIntRead? _tryReadVarInt(List<int> bytes, int offset) {
    var value = 0;
    var position = 0;

    for (var i = offset; i < bytes.length; i++) {
      final currentByte = bytes[i];
      value |= (currentByte & 0x7f) << position;

      if ((currentByte & 0x80) == 0) {
        return _VarIntRead(value: value, bytesRead: i - offset + 1);
      }

      position += 7;
      if (position >= 35) {
        throw const FormatException('VarInt too big');
      }
    }

    return null;
  }
}

class _VarIntRead {
  final int value;
  final int bytesRead;

  const _VarIntRead({required this.value, required this.bytesRead});
}
