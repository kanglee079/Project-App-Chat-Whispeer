import { User, IUser } from '../models/User';
import { Types } from 'mongoose';

export class UserRepository {
  async create(data: Partial<IUser>): Promise<IUser> {
    const user = new User(data);
    return await user.save();
  }

  async findById(id: string): Promise<IUser | null> {
    return await User.findById(id);
  }

  async findByEmail(email: string): Promise<IUser | null> {
    return await User.findOne({ email });
  }

  async findByEmailWithPassword(email: string): Promise<IUser | null> {
    return await User.findOne({ email }).select('+password');
  }

  async updateById(id: string, data: Partial<IUser>): Promise<IUser | null> {
    return await User.findByIdAndUpdate(id, data, { new: true });
  }

  async updateCoins(userId: string, amount: number): Promise<IUser | null> {
    return await User.findByIdAndUpdate(
      userId,
      { $inc: { coins: amount } },
      { new: true }
    );
  }

  async mergeAnonymousUser(anonymousUserId: string, registeredUserId: string): Promise<void> {
    // Get anonymous user data
    const anonymousUser = await this.findById(anonymousUserId);
    if (!anonymousUser || !anonymousUser.isAnonymous) {
      return; // Nothing to merge
    }

    const registeredUser = await this.findById(registeredUserId);
    if (!registeredUser) {
      return;
    }

    // Merge coins (add anonymous coins to registered user)
    if (anonymousUser.coins > 0) {
      await this.updateCoins(registeredUserId, anonymousUser.coins);
    }

    // Note: Posts and comments will be transferred in their respective repositories
  }
}

