import { Comment, IComment } from '../models/Comment';
import { Types } from 'mongoose';

export class CommentRepository {
  async create(data: Partial<IComment>): Promise<IComment> {
    const comment = new Comment(data);
    return await comment.save();
  }

  async findByPostId(postId: string): Promise<IComment[]> {
    return await Comment.find({ postId, isDeleted: false })
      .populate('userId', 'nickname avatarUrl')
      .sort({ createdAt: -1 });
  }

  async transferComments(fromUserId: string, toUserId: string): Promise<number> {
    const result = await Comment.updateMany(
      { userId: fromUserId },
      { $set: { userId: toUserId } }
    );
    return result.modifiedCount;
  }
}

