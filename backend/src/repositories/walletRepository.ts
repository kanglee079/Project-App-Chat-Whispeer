import { Transaction, ITransaction } from '../models/Transaction';
import { Types } from 'mongoose';

export class WalletRepository {
  async createTransaction(data: Partial<ITransaction>): Promise<ITransaction> {
    const transaction = new Transaction(data);
    return await transaction.save();
  }

  async getUserTransactions(
    userId: string,
    limit: number = 50
  ): Promise<ITransaction[]> {
    return await Transaction.find({ userId })
      .sort({ createdAt: -1 })
      .limit(limit);
  }
}

