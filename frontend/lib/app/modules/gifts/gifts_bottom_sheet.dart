import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/gift_model.dart';
import '../../data/repositories/gift_repository.dart';
import '../../core/utils/snackbar_utils.dart';

class GiftsBottomSheet extends StatelessWidget {
  final String targetType; // 'post' | 'user'
  final String targetId;

  const GiftsBottomSheet({
    super.key,
    required this.targetType,
    required this.targetId,
  });

  @override
  Widget build(BuildContext context) {
    final giftRepository = Get.put(GiftRepository());
    return FutureBuilder<List<GiftModel>>(
      future: giftRepository.getAllGifts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 300,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const SizedBox(
            height: 300,
            child: Center(child: Text('No gifts available')),
          );
        }

        return Container(
          height: 400,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Send Gift',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final gift = snapshot.data![index];
                    return InkWell(
                      onTap: () async {
                        try {
                          await giftRepository.sendGift(
                            giftId: gift.id,
                            targetType: targetType,
                            targetId: targetId,
                          );
                          Get.back();
                          SnackbarUtils.showSuccess('Gift sent!');
                        } catch (e) {
                          SnackbarUtils.showError(e.toString());
                        }
                      },
                      child: Card(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(gift.icon, style: const TextStyle(fontSize: 32)),
                            const SizedBox(height: 8),
                            Text(
                              gift.name,
                              style: const TextStyle(fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              '${gift.priceCoins} coins',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

