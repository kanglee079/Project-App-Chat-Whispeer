import { Request, Response, NextFunction } from 'express';
import { GiftService } from '../services/giftService';
import { AuthRequest } from '../core/middleware/authMiddleware';

export class GiftController {
  private giftService: GiftService;

  constructor() {
    this.giftService = new GiftService();
  }

  getAllGifts = async (
    req: Request,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const gifts = await this.giftService.getAllGifts();
      res.json({
        success: true,
        data: gifts,
      });
    } catch (error) {
      next(error);
    }
  };

  sendGift = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.userId!;
      const { giftId, targetType, targetId } = req.body;
      const result = await this.giftService.sendGift(
        userId,
        giftId,
        targetType,
        targetId
      );
      res.json({
        success: true,
        data: result,
      });
    } catch (error) {
      next(error);
    }
  };
}

