import { TopicRepository } from '../repositories/topicRepository';
import { AppError } from '../core/errors/AppError';

export class TopicService {
  private topicRepository: TopicRepository;

  constructor() {
    this.topicRepository = new TopicRepository();
  }

  async getAllTopics(): Promise<any[]> {
    const topics = await this.topicRepository.findAll();
    return topics.map((topic) => ({
      id: topic._id,
      name: topic.name,
      slug: topic.slug,
      description: topic.description,
    }));
  }
}

