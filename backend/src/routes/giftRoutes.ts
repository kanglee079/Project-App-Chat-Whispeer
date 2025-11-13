import { Router } from 'express';
import { GiftController } from '../controllers/giftController';
import { authMiddleware } from '../core/middleware/authMiddleware';

const router = Router();
const giftController = new GiftController();

router.get('/', giftController.getAllGifts);
router.post('/send', authMiddleware, giftController.sendGift);

export default router;

