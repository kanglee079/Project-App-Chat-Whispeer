import { Block } from '../models/Block';
import { AppError } from '../core/errors/AppError';
import { validateObjectId } from '../core/utils/validators';

export class BlockService {
  async blockUser(userId: string, blockedUserId: string): Promise<any> {
    validateObjectId(blockedUserId, 'blockedUserId');

    if (userId === blockedUserId) {
      throw new AppError('Cannot block yourself', 400);
    }

    const existingBlock = await Block.findOne({ userId, blockedUserId });
    if (existingBlock) {
      throw new AppError('User already blocked', 400);
    }

    const block = await Block.create({ userId, blockedUserId });
    return {
      id: block._id,
      success: true,
      message: 'User blocked successfully',
    };
  }
}

