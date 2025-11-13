import { Request, Response, NextFunction } from 'express';
import { WalletService } from '../services/walletService';
import { AuthRequest } from '../core/middleware/authMiddleware';

export class WalletController {
  private walletService: WalletService;

  constructor() {
    this.walletService = new WalletService();
  }

  getWallet = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.userId!;
      const wallet = await this.walletService.getWallet(userId);
      res.json({
        success: true,
        data: wallet,
      });
    } catch (error) {
      next(error);
    }
  };
}

