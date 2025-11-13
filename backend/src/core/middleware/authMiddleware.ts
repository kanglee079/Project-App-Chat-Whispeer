import { Request, Response, NextFunction } from 'express';
import jwt from 'jsonwebtoken';
import { config } from '../../config/env';
import { AppError } from '../errors/AppError';
import { UserRepository } from '../../repositories/userRepository';

export interface AuthRequest extends Request {
  userId?: string;
  user?: any;
}

const userRepository = new UserRepository();

export const authMiddleware = (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): void => {
  try {
    const authHeader = req.headers.authorization;
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      throw new AppError('Authentication required', 401);
    }

    const token = authHeader.substring(7);
    const decoded = jwt.verify(token, config.jwtSecret) as { userId: string };
    req.userId = decoded.userId;
    next();
  } catch (error) {
    if (error instanceof AppError) {
      throw error;
    }
    throw new AppError('Invalid or expired token', 401);
  }
};

export const requireRegisteredUser = async (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): Promise<void> => {
  try {
    if (!req.userId) {
      throw new AppError('Authentication required', 401);
    }

    const user = await userRepository.findById(req.userId);
    if (!user) {
      throw new AppError('User not found', 404);
    }

    if (user.isAnonymous) {
      throw new AppError('Please register/login to use this feature', 403);
    }

    req.user = user;
    next();
  } catch (error) {
    next(error);
  }
};

