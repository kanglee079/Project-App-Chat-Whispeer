import { Router } from 'express';
import { AIChatController } from '../controllers/aiChatController';
import { authMiddleware, requireRegisteredUser } from '../core/middleware/authMiddleware';
import { aiChatLimiter } from '../core/middleware/rateLimitMiddleware';

const router = Router();
const aiChatController = new AIChatController();

router.get('/', authMiddleware, requireRegisteredUser, aiChatController.getSession);
router.post('/message', authMiddleware, requireRegisteredUser, aiChatLimiter, aiChatController.sendMessage);

export default router;

