import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// WebAR Screen
/// Opens WebAR experience in external browser for web compatibility
/// NOTE: Uses url_launcher instead of webview_flutter for cross-platform support
class WebARScreen extends StatefulWidget {
  final String url;

  const WebARScreen({super.key, required this.url});

  @override
  State<WebARScreen> createState() => _WebARScreenState();
}

class _WebARScreenState extends State<WebARScreen> {
  bool _isLoading = true;
  String _title = 'Loading...';

  @override
  void initState() {
    super.initState();
    _openWebAR();
  }

  /// Open WebAR URL in external browser
  Future<void> _openWebAR() async {
    try {
      final uri = Uri.parse(widget.url);

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);

        // Update state after launching
        if (mounted) {
          setState(() {
            _isLoading = false;
            _title = 'WebAR Opened';
          });
        }
      } else {
        _showErrorDialog('Could not launch WebAR URL');
      }
    } catch (e) {
      _showErrorDialog('Failed to open WebAR: $e');
    }
  }

  /// Show error dialog
  void _showErrorDialog(String message) {
    if (mounted) {
      setState(() {
        _isLoading = false;
        _title = 'Error';
      });

      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('WebAR Error'),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop(); // Go back to previous screen
                },
                child: const Text('OK'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _openWebAR(); // Retry
                },
                child: const Text('Retry'),
              ),
            ],
          );
        },
      );
    }
  }

  /// Show AR instructions dialog
  void _showARInstructions() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('AR Instructions'),
          content: const SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'How to use AR mode:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 12),
                Text('1. Look for the "View in AR" button on the 3D model'),
                Text('2. Tap the button to start AR experience'),
                Text('3. Point your camera at a flat surface'),
                Text('4. Move your device to place the 3D model'),
                Text('5. Use gestures to rotate and zoom the model'),
                SizedBox(height: 12),
                Text(
                  'Note: AR mode works best in well-lit areas with textured surfaces.',
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Got it!'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(_title, style: const TextStyle(color: Colors.white)),
        actions: [
          if (!_isLoading)
            IconButton(
              icon: const Icon(Icons.refresh, color: Colors.white),
              onPressed: _openWebAR,
            ),
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: _showARInstructions,
          ),
        ],
      ),
      body: Center(
        child: _isLoading
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Opening WebAR Experience...',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Opening in external browser...',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              )
            : Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.open_in_browser,
                      size: 80,
                      color: Colors.orange[400],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'WebAR Opened in Browser',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Check your browser for the 3D food model',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton.icon(
                      onPressed: _openWebAR,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reopen WebAR'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange[400],
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
