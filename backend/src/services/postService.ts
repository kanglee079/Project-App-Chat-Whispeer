import { PostRepository } from '../repositories/postRepository';
import { TopicRepository } from '../repositories/topicRepository';
import { AppError } from '../core/errors/AppError';
import { validateRequired, validateStringLength } from '../core/utils/validators';

export class PostService {
  private postRepository: PostRepository;
  private topicRepository: TopicRepository;

  constructor() {
    this.postRepository = new PostRepository();
    this.topicRepository = new TopicRepository();
  }

  async createPost(
    userId: string,
    topicId: string,
    content: string,
    tags: string[] = []
  ): Promise<any> {
    validateRequired(content, 'content');
    validateStringLength(content, 'content', 1, 5000);

    const topic = await this.topicRepository.findById(topicId);
    if (!topic) {
      throw new AppError('Topic not found', 404);
    }

    const post = await this.postRepository.create({
      userId,
      topicId,
      content,
      tags,
    });

    const populated = await this.postRepository.findById(post._id.toString());
    return {
      id: populated!._id,
      topicId: populated!.topicId,
      userId: populated!.userId,
      content: populated!.content,
      tags: populated!.tags,
      likeCount: populated!.likeCount,
      commentCount: populated!.commentCount,
      createdAt: populated!.createdAt,
    };
  }

  async getPostById(postId: string): Promise<any> {
    const post = await this.postRepository.findById(postId);
    if (!post || post.isDeleted) {
      throw new AppError('Post not found', 404);
    }
    return {
      id: post._id,
      topicId: post.topicId,
      userId: post.userId,
      content: post.content,
      tags: post.tags,
      likeCount: post.likeCount,
      commentCount: post.commentCount,
      createdAt: post.createdAt,
    };
  }

  async getPosts(topicId?: string, page: number = 1, limit: number = 20): Promise<any[]> {
    const posts = topicId
      ? await this.postRepository.findByTopic(topicId, page, limit)
      : await this.postRepository.findAll(page, limit);

    return posts.map((post) => ({
      id: post._id,
      topicId: post.topicId,
      userId: post.userId,
      content: post.content,
      tags: post.tags,
      likeCount: post.likeCount,
      commentCount: post.commentCount,
      createdAt: post.createdAt,
    }));
  }
}

