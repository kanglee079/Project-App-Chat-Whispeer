import { Report, IReport } from '../models/Report';
import { Types } from 'mongoose';

export class ReportRepository {
  async create(data: Partial<IReport>): Promise<IReport> {
    const report = new Report(data);
    return await report.save();
  }
}

