import { Topic, ITopic } from '../models/Topic';

export class TopicRepository {
  async findAll(): Promise<ITopic[]> {
    return await Topic.find().sort({ createdAt: -1 });
  }

  async findById(id: string): Promise<ITopic | null> {
    return await Topic.findById(id);
  }

  async findBySlug(slug: string): Promise<ITopic | null> {
    return await Topic.findOne({ slug });
  }
}

