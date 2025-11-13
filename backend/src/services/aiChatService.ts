import { AIChatRepository } from '../repositories/aiChatRepository';
import { UserRepository } from '../repositories/userRepository';
import { AppError } from '../core/errors/AppError';
import { validateRequired } from '../core/utils/validators';

const FREE_DAILY_LIMIT = 10;
const PRO_DAILY_LIMIT = 100;

export class AIChatService {
  private aiChatRepository: AIChatRepository;
  private userRepository: UserRepository;

  constructor() {
    this.aiChatRepository = new AIChatRepository();
    this.userRepository = new UserRepository();
  }

  async getSession(userId: string): Promise<any> {
    const session = await this.aiChatRepository.findByUserId(userId);
    const user = await this.userRepository.findById(userId);
    if (!user) {
      throw new AppError('User not found', 404);
    }

    if (!session) {
      const dailyLimit = await this.getDailyLimit(userId);
      return { messages: [], remainingQuota: dailyLimit, dailyLimit };
    }

    const today = new Date();
    today.setHours(0, 0, 0, 0);
    const todayMessages = session.messages.filter(
      (msg) => new Date(msg.createdAt) >= today
    );

    const dailyLimit = await this.getDailyLimit(userId);
    const remainingQuota = Math.max(0, dailyLimit - todayMessages.length);

    return {
      messages: session.messages,
      remainingQuota,
      dailyLimit,
    };
  }

  async sendMessage(userId: string, message: string): Promise<any> {
    validateRequired(message, 'message');

    const user = await this.userRepository.findById(userId);
    if (!user) {
      throw new AppError('User not found', 404);
    }

    if (user.isAnonymous) {
      throw new AppError('Please register/login to use AI chat', 403);
    }

    const session = await this.aiChatRepository.findByUserId(userId);
    const today = new Date();
    today.setHours(0, 0, 0, 0);

    if (session) {
      const todayMessages = session.messages.filter(
        (msg) => new Date(msg.createdAt) >= today
      );
      const dailyLimit = await this.getDailyLimit(userId);

      if (todayMessages.length >= dailyLimit) {
        throw new AppError(
          `Daily AI chat limit reached (${dailyLimit} messages)`,
          429
        );
      }
    }

    // Simulate AI response (in production, integrate with OpenAI/Anthropic)
    const aiResponse = this.generateAIResponse(message);

    const userMessage = {
      role: 'user' as const,
      content: message,
      createdAt: new Date(),
    };

    const assistantMessage = {
      role: 'assistant' as const,
      content: aiResponse,
      createdAt: new Date(),
    };

    await this.aiChatRepository.addMessage(userId, userMessage);
    await this.aiChatRepository.addMessage(userId, assistantMessage);

    const updatedSession = await this.aiChatRepository.findByUserId(userId);
    const todayMessagesCount = updatedSession!.messages.filter(
      (msg) => new Date(msg.createdAt) >= today
    ).length;
    const dailyLimit = await this.getDailyLimit(userId);

    return {
      userMessage,
      assistantMessage,
      remainingQuota: Math.max(0, dailyLimit - todayMessagesCount),
      dailyLimit,
    };
  }

  private async getDailyLimit(userId: string): Promise<number> {
    const user = await this.userRepository.findById(userId);
    if (user && user.isPro && user.proExpireAt && user.proExpireAt > new Date()) {
      return PRO_DAILY_LIMIT;
    }
    return FREE_DAILY_LIMIT;
  }

  private generateAIResponse(userMessage: string): string {
    // Placeholder AI response - replace with actual AI integration
    const responses = [
      "I understand how you're feeling. Can you tell me more about what's on your mind?",
      "Thank you for sharing that with me. It sounds like you're going through a lot right now.",
      "I'm here to listen and support you. What would help you feel better?",
      "That must be difficult for you. Remember, you're not alone in this.",
      "I appreciate you opening up. Let's work through this together.",
    ];
    return responses[Math.floor(Math.random() * responses.length)];
  }
}

