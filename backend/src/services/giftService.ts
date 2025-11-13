import { GiftRepository } from '../repositories/giftRepository';
import { UserRepository } from '../repositories/userRepository';
import { WalletRepository } from '../repositories/walletRepository';
import { AppError } from '../core/errors/AppError';
import { validateRequired, validateObjectId } from '../core/utils/validators';

export class GiftService {
  private giftRepository: GiftRepository;
  private userRepository: UserRepository;
  private walletRepository: WalletRepository;

  constructor() {
    this.giftRepository = new GiftRepository();
    this.userRepository = new UserRepository();
    this.walletRepository = new WalletRepository();
  }

  async getAllGifts(): Promise<any[]> {
    const gifts = await this.giftRepository.findAll();
    return gifts.map((gift) => ({
      id: gift._id,
      name: gift.name,
      icon: gift.icon,
      priceCoins: gift.priceCoins,
    }));
  }

  async sendGift(
    userId: string,
    giftId: string,
    targetType: 'post' | 'user',
    targetId: string
  ): Promise<any> {
    validateRequired(giftId, 'giftId');
    validateRequired(targetId, 'targetId');
    validateObjectId(giftId, 'giftId');
    validateObjectId(targetId, 'targetId');

    const gift = await this.giftRepository.findById(giftId);
    if (!gift) {
      throw new AppError('Gift not found', 404);
    }

    const user = await this.userRepository.findById(userId);
    if (!user) {
      throw new AppError('User not found', 404);
    }

    if (user.coins < gift.priceCoins) {
      throw new AppError('Insufficient coins', 400);
    }

    await this.userRepository.updateCoins(userId, -gift.priceCoins);
    await this.walletRepository.createTransaction({
      userId,
      type: 'gift',
      amount: -gift.priceCoins,
      meta: {
        giftId,
        giftName: gift.name,
        targetType,
        targetId,
      },
    });

    return {
      success: true,
      remainingCoins: user.coins - gift.priceCoins,
      gift: {
        id: gift._id,
        name: gift.name,
        icon: gift.icon,
      },
    };
  }
}

