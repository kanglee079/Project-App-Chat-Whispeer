import { Request, Response, NextFunction } from 'express';
import { AIChatService } from '../services/aiChatService';
import { AuthRequest } from '../core/middleware/authMiddleware';

export class AIChatController {
  private aiChatService: AIChatService;

  constructor() {
    this.aiChatService = new AIChatService();
  }

  getSession = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.userId!;
      const session = await this.aiChatService.getSession(userId);
      res.json({
        success: true,
        data: session,
      });
    } catch (error) {
      next(error);
    }
  };

  sendMessage = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.userId!;
      const { message } = req.body;
      const result = await this.aiChatService.sendMessage(userId, message);
      res.json({
        success: true,
        data: result,
      });
    } catch (error) {
      next(error);
    }
  };
}

