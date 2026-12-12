import 'package:web_socket_channel/web_socket_channel.dart';

/// WebSocket client skeleton for chat and live updates.
///
/// Phase 1 connects and returns the channel; authentication arrives with the
/// chat phase (guide 05), where the first message carries a fresh nonce rather
/// than putting a token in the URL.
class WsClient {
  WsClient({required this.baseUri});

  final Uri baseUri;

  WebSocketChannel connect() {
    final uri = baseUri.replace(
      path:
          '${baseUri.path.endsWith('/') ? baseUri.path.substring(0, baseUri.path.length - 1) : baseUri.path}/ws',
    );
    return WebSocketChannel.connect(uri);
  }
}
