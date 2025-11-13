import { Gift, IGift } from '../models/Gift';

export class GiftRepository {
  async findAll(): Promise<IGift[]> {
    return await Gift.find().sort({ priceCoins: 1 });
  }

  async findById(id: string): Promise<IGift | null> {
    return await Gift.findById(id);
  }
}

