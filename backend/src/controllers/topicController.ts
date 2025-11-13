import { Request, Response, NextFunction } from 'express';
import { TopicService } from '../services/topicService';

export class TopicController {
  private topicService: TopicService;

  constructor() {
    this.topicService = new TopicService();
  }

  getAllTopics = async (
    req: Request,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const topics = await this.topicService.getAllTopics();
      res.json({
        success: true,
        data: topics,
      });
    } catch (error) {
      next(error);
    }
  };
}

