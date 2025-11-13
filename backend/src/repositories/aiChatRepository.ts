import { AIChatSession, IAIChatSession, IAIMessage } from '../models/AIChatSession';
import { Types } from 'mongoose';

export class AIChatRepository {
  async findByUserId(userId: string): Promise<IAIChatSession | null> {
    return await AIChatSession.findOne({ userId });
  }

  async createOrUpdate(
    userId: string,
    messages: IAIMessage[]
  ): Promise<IAIChatSession> {
    return await AIChatSession.findOneAndUpdate(
      { userId },
      { messages, updatedAt: new Date() },
      { upsert: true, new: true }
    );
  }

  async addMessage(
    userId: string,
    message: IAIMessage
  ): Promise<IAIChatSession | null> {
    return await AIChatSession.findOneAndUpdate(
      { userId },
      { $push: { messages: message }, $set: { updatedAt: new Date() } },
      { upsert: true, new: true }
    );
  }
}

