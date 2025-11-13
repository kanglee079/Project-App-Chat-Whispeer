import { Router } from 'express';
import { WalletController } from '../controllers/walletController';
import { authMiddleware } from '../core/middleware/authMiddleware';

const router = Router();
const walletController = new WalletController();

router.get('/', authMiddleware, walletController.getWallet);

export default router;

