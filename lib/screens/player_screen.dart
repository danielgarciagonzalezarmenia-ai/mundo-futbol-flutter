import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../services/webview_service.dart';
import '../services/channel_service.dart';

class PlayerScreen extends StatefulWidget {
  final String channelName;
  final String? tempStreamUrl;

  const PlayerScreen({
    super.key,
    required this.channelName,
    this.tempStreamUrl,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late WebViewService _webViewService;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  Future<void> _initializeWebView() async {
    _webViewService = WebViewService(
      onNavigationBlocked: (domain) {
        _showBlockedSnackBar(domain);
      },
      onPageFinished: () {
        setState(() {
          _isLoading = false;
        });
      },
    );

    await _webViewService.initialize();

    final streamUrl = widget.tempStreamUrl ?? 
        ChannelService.getStreamUrl(widget.channelName);
    
    await _webViewService.loadUrl(streamUrl);
  }

  void _showBlockedSnackBar(String domain) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$domain bloqueado'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Permitir',
          onPressed: () {
            // Implementar lógica para agregar a whitelist
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080911),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0f1020),
        title: Text(widget.channelName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () async {
              setState(() {
                _isLoading = true;
              });
              final streamUrl = widget.tempStreamUrl ?? 
                  ChannelService.getStreamUrl(widget.channelName);
              await _webViewService.loadUrl(streamUrl);
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Implementar pantalla de configuración
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7f2cff)),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Cargando...',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            )
          : WebViewWidget(controller: _webViewService.controller),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
