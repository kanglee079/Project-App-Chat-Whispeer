import { Request, Response, NextFunction } from 'express';
import { PostService } from '../services/postService';
import { AuthRequest } from '../core/middleware/authMiddleware';

export class PostController {
  private postService: PostService;

  constructor() {
    this.postService = new PostService();
  }

  createPost = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const { topicId, content, tags } = req.body;
      const userId = req.userId!;

      const post = await this.postService.createPost(
        userId,
        topicId,
        content,
        tags || []
      );
      res.status(201).json({
        success: true,
        data: post,
      });
    } catch (error) {
      next(error);
    }
  };

  getPostById = async (
    req: Request,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const { id } = req.params;
      
      // Validate id is a valid ObjectId (not "create")
      if (!/^[0-9a-fA-F]{24}$/.test(id)) {
        return res.status(404).json({
          success: false,
          error: 'Post not found',
        });
      }
      
      const post = await this.postService.getPostById(id);
      res.json({
        success: true,
        data: post,
      });
    } catch (error) {
      next(error);
    }
  };

  getPosts = async (
    req: Request,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const { topicId, page = '1', limit = '20' } = req.query;
      const posts = await this.postService.getPosts(
        topicId as string | undefined,
        parseInt(page as string, 10),
        parseInt(limit as string, 10)
      );
      res.json({
        success: true,
        data: posts,
      });
    } catch (error) {
      next(error);
    }
  };
}

