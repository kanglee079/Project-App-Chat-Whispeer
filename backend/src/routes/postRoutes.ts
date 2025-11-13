import { Router } from 'express';
import { PostController } from '../controllers/postController';
import { authMiddleware } from '../core/middleware/authMiddleware';

const router = Router();
const postController = new PostController();

router.get('/', postController.getPosts);
router.post('/', authMiddleware, postController.createPost);
router.get('/create', (req, res) => res.status(404).json({ success: false, error: 'Route not found' })); // Prevent /posts/create from matching /:id
router.get('/:id', postController.getPostById);

export default router;

