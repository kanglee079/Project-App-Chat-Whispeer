import { ReportRepository } from '../repositories/reportRepository';
import { AppError } from '../core/errors/AppError';
import { validateRequired, validateStringLength } from '../core/utils/validators';

export class ReportService {
  private reportRepository: ReportRepository;

  constructor() {
    this.reportRepository = new ReportRepository();
  }

  async createReport(
    reporterId: string,
    targetType: 'post' | 'comment' | 'user',
    targetId: string,
    reason: string
  ): Promise<any> {
    validateRequired(reason, 'reason');
    validateStringLength(reason, 'reason', 1, 500);

    const report = await this.reportRepository.create({
      reporterId,
      targetType,
      targetId,
      reason,
    });

    return {
      id: report._id,
      success: true,
      message: 'Report submitted successfully',
    };
  }
}

