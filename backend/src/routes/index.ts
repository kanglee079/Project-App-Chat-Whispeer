import { Router } from 'express';
import authRoutes from './authRoutes';
import topicRoutes from './topicRoutes';
import postRoutes from './postRoutes';
import commentRoutes from './commentRoutes';
import aiChatRoutes from './aiChatRoutes';
import walletRoutes from './walletRoutes';
import giftRoutes from './giftRoutes';
import reportRoutes from './reportRoutes';
import blockRoutes from './blockRoutes';

const router = Router();

router.use('/auth', authRoutes);
router.use('/topics', topicRoutes);
// Comments routes must come before posts routes to avoid /posts/create matching /posts/:id
router.use('/posts/:postId/comments', commentRoutes);
router.use('/posts', postRoutes);
router.use('/ai/chat', aiChatRoutes);
router.use('/wallet', walletRoutes);
router.use('/gifts', giftRoutes);
router.use('/report', reportRoutes);
router.use('/block', blockRoutes);

export default router;

