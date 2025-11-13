import { Request, Response, NextFunction } from 'express';
import { BlockService } from '../services/blockService';
import { AuthRequest } from '../core/middleware/authMiddleware';

export class BlockController {
  private blockService: BlockService;

  constructor() {
    this.blockService = new BlockService();
  }

  blockUser = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.userId!;
      const { blockedUserId } = req.body;
      const result = await this.blockService.blockUser(userId, blockedUserId);
      res.status(201).json({
        success: true,
        data: result,
      });
    } catch (error) {
      next(error);
    }
  };
}

