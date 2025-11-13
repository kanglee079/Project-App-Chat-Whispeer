import jwt from 'jsonwebtoken';
import bcrypt from 'bcryptjs';
import { config } from '../config/env';
import { UserRepository } from '../repositories/userRepository';
import { PostRepository } from '../repositories/postRepository';
import { CommentRepository } from '../repositories/commentRepository';
import { AppError } from '../core/errors/AppError';
import { validateRequired, validateStringLength } from '../core/utils/validators';

const avatars = [
  'https://api.dicebear.com/7.x/avataaars/svg?seed=',
  'https://api.dicebear.com/7.x/bottts/svg?seed=',
  'https://api.dicebear.com/7.x/personas/svg?seed=',
];

const nicknames = [
  'Whisperer',
  'Anonymous',
  'SecretKeeper',
  'SilentOne',
  'Shadow',
  'Mystery',
  'Hidden',
  'Unknown',
];

export class AuthService {
  private userRepository: UserRepository;
  private postRepository: PostRepository;
  private commentRepository: CommentRepository;

  constructor() {
    this.userRepository = new UserRepository();
    this.postRepository = new PostRepository();
    this.commentRepository = new CommentRepository();
  }

  async createAnonymousUser(): Promise<{ user: any; token: string }> {
    const randomSeed = Math.random().toString(36).substring(7);
    const randomNickname =
      nicknames[Math.floor(Math.random() * nicknames.length)] +
      Math.floor(Math.random() * 1000);
    const randomAvatar =
      avatars[Math.floor(Math.random() * avatars.length)] + randomSeed;

    const user = await this.userRepository.create({
      nickname: randomNickname,
      avatarUrl: randomAvatar,
      bio: '',
      coins: 100,
      isAnonymous: true,
    });

    const token = jwt.sign({ userId: user._id.toString() }, config.jwtSecret, {
      expiresIn: '365d',
    });

    return {
      user: {
        id: user._id,
        nickname: user.nickname,
        avatarUrl: user.avatarUrl,
        bio: user.bio,
        isPro: user.isPro,
        coins: user.coins,
        isAnonymous: true,
      },
      token,
    };
  }

  async register(
    email: string,
    password: string,
    nickname: string,
    anonymousUserId?: string
  ): Promise<{ user: any; token: string }> {
    validateRequired(email, 'email');
    validateRequired(password, 'password');
    validateRequired(nickname, 'nickname');
    validateStringLength(password, 'password', 6, 100);
    validateStringLength(nickname, 'nickname', 1, 50);

    // Check if email already exists
    const existingUser = await this.userRepository.findByEmail(email);
    if (existingUser) {
      throw new AppError('Email already registered', 400);
    }

    // Hash password
    const hashedPassword = await bcrypt.hash(password, 10);

    // Generate avatar
    const randomSeed = Math.random().toString(36).substring(7);
    const randomAvatar =
      avatars[Math.floor(Math.random() * avatars.length)] + randomSeed;

    const user = await this.userRepository.create({
      email,
      password: hashedPassword,
      nickname,
      avatarUrl: randomAvatar,
      bio: '',
      coins: 100,
      isAnonymous: false,
    });

    // Merge anonymous user data if provided
    if (anonymousUserId) {
      await this.mergeAnonymousUserData(anonymousUserId, user._id.toString());
    }

    const token = jwt.sign({ userId: user._id.toString() }, config.jwtSecret, {
      expiresIn: '365d',
    });

    return {
      user: {
        id: user._id,
        email: user.email,
        nickname: user.nickname,
        avatarUrl: user.avatarUrl,
        bio: user.bio,
        isPro: user.isPro,
        coins: user.coins,
        isAnonymous: false,
      },
      token,
    };
  }

  async login(
    email: string,
    password: string,
    anonymousUserId?: string
  ): Promise<{ user: any; token: string }> {
    validateRequired(email, 'email');
    validateRequired(password, 'password');

    const user = await this.userRepository.findByEmailWithPassword(email);
    if (!user || !user.password) {
      throw new AppError('Invalid email or password', 401);
    }

    const isPasswordValid = await bcrypt.compare(password, user.password);
    if (!isPasswordValid) {
      throw new AppError('Invalid email or password', 401);
    }

    if (user.banned) {
      throw new AppError('Account is banned', 403);
    }

    // Merge anonymous user data if provided
    if (anonymousUserId && anonymousUserId !== user._id.toString()) {
      await this.mergeAnonymousUserData(anonymousUserId, user._id.toString());
    }

    const token = jwt.sign({ userId: user._id.toString() }, config.jwtSecret, {
      expiresIn: '365d',
    });

    return {
      user: {
        id: user._id,
        email: user.email,
        nickname: user.nickname,
        avatarUrl: user.avatarUrl,
        bio: user.bio,
        isPro: user.isPro,
        coins: user.coins,
        isAnonymous: false,
      },
      token,
    };
  }

  private async mergeAnonymousUserData(
    anonymousUserId: string,
    registeredUserId: string
  ): Promise<void> {
    try {
      // Merge user data (coins, etc.)
      await this.userRepository.mergeAnonymousUser(anonymousUserId, registeredUserId);

      // Transfer posts
      await this.postRepository.transferPosts(anonymousUserId, registeredUserId);

      // Transfer comments
      await this.commentRepository.transferComments(anonymousUserId, registeredUserId);
    } catch (error) {
      // Log error but don't fail the login/register process
      console.error('Error merging anonymous user data:', error);
    }
  }

  async getUserById(userId: string): Promise<any> {
    const user = await this.userRepository.findById(userId);
    if (!user) {
      throw new AppError('User not found', 404);
    }
    return {
      id: user._id,
      email: user.email,
      nickname: user.nickname,
      avatarUrl: user.avatarUrl,
      bio: user.bio,
      isPro: user.isPro,
      coins: user.coins,
      isAnonymous: user.isAnonymous,
    };
  }
}

