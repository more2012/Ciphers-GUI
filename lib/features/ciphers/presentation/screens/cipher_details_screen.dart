import 'package:flutter/material.dart';
import '../../domain/cipher_interface.dart';
import '../../domain/one_time_pad_cipher.dart';
import '../widgets/shared_widgets.dart';

class CipherDetailsScreen extends StatefulWidget {
  final Cipher cipher;

  const CipherDetailsScreen({super.key, required this.cipher});

  @override
  State<CipherDetailsScreen> createState() => _CipherDetailsScreenState();
}

class _CipherDetailsScreenState extends State<CipherDetailsScreen> {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _keyController = TextEditingController();
  String _result = '';
  String? _error;

  @override
  void dispose() {
    _inputController.dispose();
    _keyController.dispose();
    super.dispose();
  }

  void _encrypt() {
    setState(() {
      _error = null;
      _result = '';
    });
    try {
      final text = _inputController.text;
      final key = _keyController.text;
      if (text.isEmpty) throw Exception('Please enter text to encrypt.');
      if (key.isEmpty) throw Exception('Please enter a key.');

      _result = widget.cipher.encrypt(text, key);
    } catch (e) {
      setState(() {
        _error = e.toString().replaceAll('Exception: ', '');
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_error!), backgroundColor: Colors.red),
      );
    }
  }

  void _decrypt() {
    setState(() {
      _error = null;
      _result = '';
    });
    try {
      final text = _inputController.text;
      final key = _keyController.text;
      if (text.isEmpty) throw Exception('Please enter text to decrypt.');
      if (key.isEmpty) throw Exception('Please enter a key.');

      _result = widget.cipher.decrypt(text, key);
    } catch (e) {
      setState(() {
        _error = e.toString().replaceAll('Exception: ', '');
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_error!), backgroundColor: Colors.red),
      );
    }
  }

  void _generateOTPKey() {
    final text = _inputController.text;
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter text first to generate a matching key.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    final key = OneTimePadCipher.generateRandomKey(text.length);
    setState(() {
      _keyController.text = key;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.cipher.name),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.info_outline), text: 'Theory'),
              Tab(icon: Icon(Icons.lock_open), text: 'Practice'),
            ],
          ),
        ),
        body: TabBarView(
          children: [_buildTheoryTab(context), _buildPracticeTab(context)],
        ),
      ),
    );
  }

  Widget _buildTheoryTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'About ${widget.cipher.name}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Text(
                widget.cipher.description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),
              Text(
                'How it works',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                widget.cipher.howItWorks,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPracticeTab(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive layout: Side-by-side on wide screens, stacked on narrow
        bool isWide = constraints.maxWidth > 800;

        Widget inputSection = Column(
          children: [
            CipherInputField(controller: _inputController),
            const SizedBox(height: 16),
            CipherKeyField(
              controller: _keyController,
              errorText: _error,
              exampleKey: widget.cipher.exampleKey,
            ),
            if (widget.cipher.id == 'otp') ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.tonalIcon(
                  onPressed: _generateOTPKey,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: const Text('Generate Random Key'),
                ),
              ),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _encrypt,
                    icon: const Icon(Icons.lock),
                    label: const Text('Encrypt'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FilledButton.tonal(
                    onPressed: _decrypt,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.lock_open),
                        SizedBox(width: 8),
                        Text('Decrypt'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        );

        Widget resultSection = CipherResultCard(
          title: 'Result',
          content: _result,
        );

        if (isWide) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 1, child: inputSection),
                const SizedBox(width: 32),
                Expanded(flex: 1, child: resultSection),
              ],
            ),
          );
        } else {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                inputSection,
                const SizedBox(height: 24),
                resultSection,
              ],
            ),
          );
        }
      },
    );
  }
}
