import 'package:flutter/material.dart';
import '../../domain/cipher_interface.dart';
import '../../domain/caesar_cipher.dart';
import '../../domain/monoalphabetic_cipher.dart';
import '../../domain/playfair_cipher.dart';
import '../../domain/hill_cipher.dart';

import '../../domain/vigenere_cipher.dart';
import '../../domain/vigenere_autokey_cipher.dart';
import '../../domain/vernam_cipher.dart';
import '../../domain/one_time_pad_cipher.dart';
import '../../domain/rail_fence_cipher.dart';
import '../../domain/row_transposition_cipher.dart';
import '../../domain/permutation_cipher.dart';
import '../../domain/des_cipher.dart';
import '../../domain/aes_cipher.dart';
import 'cipher_details_screen.dart';

class CiphersListScreen extends StatelessWidget {
  CiphersListScreen({super.key});

  final List<Cipher> ciphers = [
    CaesarCipher(),
    MonoalphabeticCipher(),
    PlayfairCipher(),
    HillCipher(),

    VigenereCipher(),
    VigenereAutokeyCipher(),
    VernamCipher(),
    OneTimePadCipher(),
    RailFenceCipher(),
    RowTranspositionCipher(),
    PermutationCipher(),
    DESCipher(),
    AESCipher(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crypto Ciphers')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = 1;
          if (constraints.maxWidth > 600) crossAxisCount = 2;
          if (constraints.maxWidth > 900) crossAxisCount = 3;

          // Calculate responsive aspect ratio
          // Width available for the grid items
          double itemWidth =
              (constraints.maxWidth - (crossAxisCount - 1) * 16 - 32) /
              crossAxisCount;
          // Image 16:9 + Title/Button Row (~60px)
          double imageHeight = itemWidth * 9 / 16;
          double contentHeight = 60;
          double desiredHeight = imageHeight + contentHeight;
          double childAspectRatio = itemWidth / desiredHeight;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: childAspectRatio,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: ciphers.length,
            itemBuilder: (context, index) {
              final cipher = ciphers[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                elevation: 2,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            CipherDetailsScreen(cipher: cipher),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Image Section
                      AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Image.network(
                          cipher.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Theme.of(
                                context,
                              ).colorScheme.surfaceVariant,
                              child: Icon(
                                Icons.security,
                                size: 48,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            );
                          },
                        ),
                      ),
                      // Content Section
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12.0,
                            vertical: 8.0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  cipher.name,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'OPEN',
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
