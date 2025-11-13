import { Router } from 'express';
import { ReportController } from '../controllers/reportController';
import { authMiddleware } from '../core/middleware/authMiddleware';

const router = Router();
const reportController = new ReportController();

router.post('/', authMiddleware, reportController.createReport);

export default router;

