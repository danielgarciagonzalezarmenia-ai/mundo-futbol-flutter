import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WebViewService {
  late WebViewController _controller;
  final Function(String)? onNavigationBlocked;
  final Function()? onPageFinished;
  List<String> _whitelistedDomains = [];
  bool _removeElements = false;

  WebViewService({
    this.onNavigationBlocked,
    this.onPageFinished,
  });

  WebViewController get controller => _controller;

  Future<void> initialize() async {
    await _loadWhitelistedDomains();
    await _loadConfiguration();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {
            _initializeWhitelistedDomains();
          },
          onPageFinished: (String url) {
            _injectListenerMethod();
            _hideHeader();
            if (_removeElements) {
              _hideBigImages();
            }
            if (onPageFinished != null) {
              onPageFinished!();
            }
          },
          onHttpError: (HttpResponseError error) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            final uri = Uri.parse(request.url);
            final domain = uri.host;

            if (_isWhitelisted(domain)) {
              return NavigationDecision.navigate;
            }

            if (onNavigationBlocked != null) {
              onNavigationBlocked!(domain);
            }
            return NavigationDecision.prevent;
          },
        ),
      )
      ..addJavaScriptChannel(
        'OrientationChange',
        onMessageReceived: (JavaScriptMessage message) {
          _toggleOrientation(message.message.toLowerCase() == 'true');
        },
      );
  }

  Future<void> _loadWhitelistedDomains() async {
    final prefs = await SharedPreferences.getInstance();
    final domains = prefs.getStringList('whitelisted_domains') ?? [];
    _whitelistedDomains = domains;
  }

  Future<void> _loadConfiguration() async {
    final prefs = await SharedPreferences.getInstance();
    _removeElements = prefs.getBool('remove_elements') ?? false;
  }

  void _initializeWhitelistedDomains() {
    // Dominios permitidos por defecto (la14hd.com y relacionados)
    _whitelistedDomains = [
      'la14hd.com',
      'tvtvhd.com',
      'tododeportes.xyz',
    ];
  }

  bool _isWhitelisted(String domain) {
    return _whitelistedDomains.any((d) => domain.contains(d));
  }

  void _injectListenerMethod() async {
    const script = '''
      document.addEventListener('fullscreenchange', (event) => {
        if(document.fullscreenElement) {
          OrientationChange.postMessage("true");
        } else {
          OrientationChange.postMessage("false");
        }
      });
    ''';
    await _controller.runJavaScript(script);
  }

  void _hideHeader() async {
    const script = '''
      var headerElements = document.querySelectorAll("[class*='header']");
      if(headerElements.length > 0) {
        headerElements.forEach(header => {
          header.style.display = 'none';
        });
      }
    ''';
    await _controller.runJavaScript(script);
  }

  void _hideBigImages() async {
    const script = '''
    (function() {
      document.querySelectorAll('iframe').forEach(iframe => {
        if (!(iframe.hasAttribute('allowfullscreen') || iframe.hasAttribute('src'))) {
          iframe.remove();
        }
      });

      const placeholder = 'https://img.icons8.com/carbon-copy/100/image.png';

      function maskImage(img) {
        if (img && img.tagName === 'IMG') {
          if (img.naturalWidth > 151 || img.naturalHeight > 151) {
            img.src = placeholder;
          }
        }
      }

      function maskAllImages(root = document) {
        root.querySelectorAll('img').forEach(maskImage);
      }

      // Mask existing images immediately
      maskAllImages();

      // Observe DOM changes globally
      const observer = new MutationObserver(mutations => {
        mutations.forEach(mutation => {
          mutation.addedNodes.forEach(node => {
            if (!node) return;

            if (node.tagName === 'IMG') {
              maskImage(node);
            } else if (node.tagName === 'IFRAME') {
              maskIframe(node);
            } else if (node.querySelectorAll) {
              maskAllImages(node);
              node.querySelectorAll('iframe').forEach(maskIframe);
            }
          });
        });
      });

      observer.observe(document.documentElement, { childList: true, subtree: true });

      function maskIframe(iframe) {
        try {
          const doc = iframe.contentDocument || iframe.contentWindow.document;
          if (!doc) return;

          doc.querySelectorAll('img').forEach(maskImage);

          const iframeObserver = new MutationObserver(mutations => {
            mutations.forEach(mutation => {
              mutation.addedNodes.forEach(node => {
                if (!node) return;
                if (node.tagName === 'IMG') {
                  maskImage(node);
                } else if (node.querySelectorAll) {
                  node.querySelectorAll('img').forEach(maskImage);
                }
              });
            });
          });

          iframeObserver.observe(doc.documentElement, { childList: true, subtree: true });
        } catch(e) {
          console.log('Cannot access iframe:', e);
        }
      }

      document.querySelectorAll('iframe').forEach(maskIframe);

    })();
    ''';
    await _controller.runJavaScript(script);
  }

  void _toggleOrientation(bool switchToLandscape) {
    // Implementar cambio de orientación si es necesario
  }

  Future<void> loadUrl(String url) async {
    await _controller.loadRequest(Uri.parse(url));
  }

  Future<void> clearCache() async {
    await _controller.clearCache();
    await _controller.clearLocalStorage();
  }
}
