import { Post, IPost } from '../models/Post';
import { Types } from 'mongoose';

export class PostRepository {
  async create(data: Partial<IPost>): Promise<IPost> {
    const post = new Post(data);
    return await post.save();
  }

  async findById(id: string): Promise<IPost | null> {
    return await Post.findById(id)
      .populate('userId', 'nickname avatarUrl')
      .populate('topicId', 'name slug');
  }

  async findByTopic(
    topicId: string,
    page: number = 1,
    limit: number = 20
  ): Promise<IPost[]> {
    return await Post.find({ topicId, isDeleted: false })
      .populate('userId', 'nickname avatarUrl')
      .sort({ createdAt: -1 })
      .skip((page - 1) * limit)
      .limit(limit);
  }

  async findAll(page: number = 1, limit: number = 20): Promise<IPost[]> {
    return await Post.find({ isDeleted: false })
      .populate('userId', 'nickname avatarUrl')
      .populate('topicId', 'name slug')
      .sort({ createdAt: -1 })
      .skip((page - 1) * limit)
      .limit(limit);
  }

  async incrementCommentCount(postId: string): Promise<void> {
    await Post.findByIdAndUpdate(postId, { $inc: { commentCount: 1 } });
  }

  async transferPosts(fromUserId: string, toUserId: string): Promise<number> {
    const result = await Post.updateMany(
      { userId: fromUserId },
      { $set: { userId: toUserId } }
    );
    return result.modifiedCount;
  }
}

