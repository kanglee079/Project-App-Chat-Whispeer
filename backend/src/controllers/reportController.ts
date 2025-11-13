import { Request, Response, NextFunction } from 'express';
import { ReportService } from '../services/reportService';
import { AuthRequest } from '../core/middleware/authMiddleware';

export class ReportController {
  private reportService: ReportService;

  constructor() {
    this.reportService = new ReportService();
  }

  createReport = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.userId!;
      const { targetType, targetId, reason } = req.body;
      const result = await this.reportService.createReport(
        userId,
        targetType,
        targetId,
        reason
      );
      res.status(201).json({
        success: true,
        data: result,
      });
    } catch (error) {
      next(error);
    }
  };
}

