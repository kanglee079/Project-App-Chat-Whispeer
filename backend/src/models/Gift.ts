import mongoose, { Schema, Document } from 'mongoose';

export interface IGift extends Document {
  name: string;
  icon: string;
  priceCoins: number;
  createdAt: Date;
}

const GiftSchema = new Schema<IGift>(
  {
    name: {
      type: String,
      required: true,
      unique: true,
    },
    icon: {
      type: String,
      required: true,
    },
    priceCoins: {
      type: Number,
      required: true,
      min: 1,
    },
  },
  {
    timestamps: { createdAt: true, updatedAt: false },
  }
);

export const Gift = mongoose.model<IGift>('Gift', GiftSchema);

