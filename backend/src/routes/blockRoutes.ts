import { Router } from 'express';
import { BlockController } from '../controllers/blockController';
import { authMiddleware } from '../core/middleware/authMiddleware';

const router = Router();
const blockController = new BlockController();

router.post('/', authMiddleware, blockController.blockUser);

export default router;

