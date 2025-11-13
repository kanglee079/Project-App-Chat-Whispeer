import { CommentRepository } from '../repositories/commentRepository';
import { PostRepository } from '../repositories/postRepository';
import { AppError } from '../core/errors/AppError';
import { validateRequired, validateStringLength } from '../core/utils/validators';

export class CommentService {
  private commentRepository: CommentRepository;
  private postRepository: PostRepository;

  constructor() {
    this.commentRepository = new CommentRepository();
    this.postRepository = new PostRepository();
  }

  async createComment(
    userId: string,
    postId: string,
    content: string
  ): Promise<any> {
    validateRequired(content, 'content');
    validateStringLength(content, 'content', 1, 1000);

    const post = await this.postRepository.findById(postId);
    if (!post || post.isDeleted) {
      throw new AppError('Post not found', 404);
    }

    const comment = await this.commentRepository.create({
      userId,
      postId,
      content,
    });

    await this.postRepository.incrementCommentCount(postId);

    const populated = await this.commentRepository.findByPostId(postId);
    const created = populated.find((c) => c._id.toString() === comment._id.toString());

    return {
      id: created!._id,
      postId: created!.postId,
      userId: created!.userId,
      content: created!.content,
      likeCount: created!.likeCount,
      createdAt: created!.createdAt,
    };
  }

  async getCommentsByPostId(postId: string): Promise<any[]> {
    const comments = await this.commentRepository.findByPostId(postId);
    return comments.map((comment) => ({
      id: comment._id,
      postId: comment.postId,
      userId: comment.userId,
      content: comment.content,
      likeCount: comment.likeCount,
      createdAt: comment.createdAt,
    }));
  }
}

