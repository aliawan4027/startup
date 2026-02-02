import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/screens/webar_screen.dart';

/// QR Scanner Screen
/// Uses mobile camera to scan QR codes and opens WebAR experience
/// NOTE: Requires camera permissions on mobile devices
class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  bool isScanning = true;

  /// Handle scanned QR code
  void _handleQRCode(String qrData) {
    // Check if QR data contains a URL
    final uri = Uri.tryParse(qrData);
    if (uri != null && uri.hasAbsolutePath) {
      // Navigate to WebAR screen with the URL
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => WebARScreen(url: qrData)),
      );
    } else {
      // Show error for invalid QR code
      _showInvalidQRDialog();
    }
  }

  /// Show dialog for invalid QR codes
  void _showInvalidQRDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Invalid QR Code'),
          content: const Text(
            'This QR code does not contain a valid WebAR URL. Please scan a food QR code.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Resume scanning
                setState(() => isScanning = true);
              },
              child: const Text('Scan Again'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // Go back to previous screen
              },
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return _buildWebScanner();
    } else {
      return _buildMobileScanner();
    }
  }

  /// Build web QR scanner (manual URL input for demo)
  Widget _buildWebScanner() {
    final urlController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Web QR Scanner',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        color: Colors.orange[50],
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // QR Code Icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.orange[400],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.qr_code_scanner,
                  size: 60,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 30),

              // Title
              const Text(
                'Web QR Scanner',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),

              const SizedBox(height: 15),

              // Description
              const Text(
                'Camera scanning is not available on web. Please enter the WebAR URL manually.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              // URL Input Field
              TextField(
                controller: urlController,
                decoration: InputDecoration(
                  labelText: 'Enter WebAR URL',
                  hintText: 'https://example.com/webar/burger.html',
                  prefixIcon: const Icon(Icons.link),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              // Scan Button
              ElevatedButton.icon(
                onPressed: () {
                  final url = urlController.text.trim();
                  if (url.isNotEmpty) {
                    _handleQRCode(url);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter a URL'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.qr_code_scanner),
                label: const Text('Open WebAR'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange[400],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 24,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Demo URLs
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Demo URLs:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildDemoUrlButton(
                      'Burger',
                      'https://your-domain.com/webar/burger.html',
                    ),
                    _buildDemoUrlButton(
                      'Pizza',
                      'https://your-domain.com/webar/pizza.html',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build demo URL button
  Widget _buildDemoUrlButton(String title, String url) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: InkWell(
        onTap: () => _handleQRCode(url),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.orange[50],
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            '$title: $url',
            style: TextStyle(color: Colors.orange[700], fontSize: 14),
          ),
        ),
      ),
    );
  }

  /// Build mobile QR scanner
  Widget _buildMobileScanner() {
    // Import mobile_scanner only for mobile platform
    return const MobileQRScanner();
  }
}

/// Mobile QR Scanner Widget
class MobileQRScanner extends StatefulWidget {
  const MobileQRScanner({super.key});

  @override
  State<MobileQRScanner> createState() => _MobileQRScannerState();
}

class _MobileQRScannerState extends State<MobileQRScanner> {
  // This will only be used on mobile, so we can safely import mobile_scanner here
  late dynamic controller;
  bool isScanning = true;

  @override
  void initState() {
    super.initState();
    _initializeScanner();
  }

  void _initializeScanner() {
    // Initialize mobile scanner only on mobile platform
    try {
      // This would be the mobile_scanner initialization
      // For now, we'll show a placeholder
    } catch (e) {
      // Handle initialization error
    }
  }

  @override
  void dispose() {
    // Dispose controller
    super.dispose();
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
        title: const Text(
          'Scan QR Code',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Stack(
        children: [
          // Placeholder for mobile scanner
          Container(
            color: Colors.grey[900],
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.qr_code_scanner, size: 80, color: Colors.orange),
                  SizedBox(height: 20),
                  Text(
                    'Mobile QR Scanner',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Camera functionality will be available\nwhen running on mobile devices',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          // Bottom Instructions
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Mobile QR Scanner',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isScanning
                        ? 'Ready to scan QR codes...'
                        : 'QR Code detected!',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
