import { WalletRepository } from '../repositories/walletRepository';
import { UserRepository } from '../repositories/userRepository';
import { AppError } from '../core/errors/AppError';

export class WalletService {
  private walletRepository: WalletRepository;
  private userRepository: UserRepository;

  constructor() {
    this.walletRepository = new WalletRepository();
    this.userRepository = new UserRepository();
  }

  async getWallet(userId: string): Promise<any> {
    const user = await this.userRepository.findById(userId);
    if (!user) {
      throw new AppError('User not found', 404);
    }

    const transactions = await this.walletRepository.getUserTransactions(
      userId,
      20
    );

    return {
      coins: user.coins,
      isPro: user.isPro,
      proExpireAt: user.proExpireAt,
      recentTransactions: transactions.map((t) => ({
        id: t._id,
        type: t.type,
        amount: t.amount,
        meta: t.meta,
        createdAt: t.createdAt,
      })),
    };
  }
}

