import { Request, Response, NextFunction } from 'express';
import { CommentService } from '../services/commentService';
import { AuthRequest } from '../core/middleware/authMiddleware';
import { validateObjectId } from '../core/utils/validators';
import { AppError } from '../core/errors/AppError';

export class CommentController {
  private commentService: CommentService;

  constructor() {
    this.commentService = new CommentService();
  }

  createComment = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const postId = req.params.postId || req.params.id;
      
      // Validate postId is a valid ObjectId
      if (!/^[0-9a-fA-F]{24}$/.test(postId)) {
        throw new AppError('Invalid post ID', 400);
      }
      
      const { content } = req.body;
      const userId = req.userId!;

      const comment = await this.commentService.createComment(
        userId,
        postId,
        content
      );
      res.status(201).json({
        success: true,
        data: comment,
      });
    } catch (error) {
      next(error);
    }
  };

  getComments = async (
    req: Request,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const postId = req.params.postId || req.params.id;
      
      // Validate postId is a valid ObjectId
      if (!/^[0-9a-fA-F]{24}$/.test(postId)) {
        throw new AppError('Invalid post ID', 400);
      }
      
      const comments = await this.commentService.getCommentsByPostId(postId);
      res.json({
        success: true,
        data: comments,
      });
    } catch (error) {
      next(error);
    }
  };
}

