import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/widgets/loading_indicator.dart';
import 'wallet_controller.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<WalletController>();
    return Scaffold(
      appBar: AppBar(title: Text('wallet'.tr)),
      body: Obx(
        () => controller.isLoading.value
            ? const LoadingIndicator()
            : controller.wallet.value == null
                ? Center(child: Text('Không có dữ liệu ví'))
                : Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                Text(
                                  'coins'.tr,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${controller.wallet.value!.coins}',
                                  style: const TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (controller.wallet.value!.isPro)
                          Card(
                            color: Colors.amber,
                            child: const Padding(
                              padding: EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Icon(Icons.star, color: Colors.white),
                                  SizedBox(width: 8),
                                  Text(
                                    'Thành viên PRO',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            // Stub for topup
                            Get.snackbar('Thông tin', 'Tính năng nạp xu sắp ra mắt');
                          },
                          child: const Text('Nạp Xu'),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            // Stub for upgrade
                            Get.snackbar('Thông tin', 'Nâng cấp PRO sắp ra mắt');
                          },
                          child: const Text('Nâng cấp PRO'),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}

