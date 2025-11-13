import { Router } from 'express';
import { CommentController } from '../controllers/commentController';
import { authMiddleware } from '../core/middleware/authMiddleware';

const router = Router({ mergeParams: true });
const commentController = new CommentController();

router.get('/', commentController.getComments);
router.post('/', authMiddleware, commentController.createComment);

export default router;

