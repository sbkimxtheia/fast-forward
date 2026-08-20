import 'package:shelf/shelf.dart';

extension RequestExtension on Request {
  Never ignore() {
    this.hijack((stream) {
      stream.sink.close();
    });
    throw UnimplementedError('This request is ignored and should not be processed further.');
  }
}
