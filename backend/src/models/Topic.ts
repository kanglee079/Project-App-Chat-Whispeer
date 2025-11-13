import mongoose, { Schema, Document } from 'mongoose';

export interface ITopic extends Document {
  name: string;
  slug: string;
  description: string;
  createdAt: Date;
}

const TopicSchema = new Schema<ITopic>(
  {
    name: {
      type: String,
      required: true,
      unique: true,
      trim: true,
    },
    slug: {
      type: String,
      required: true,
      unique: true,
      lowercase: true,
    },
    description: {
      type: String,
      default: '',
    },
  },
  {
    timestamps: { createdAt: true, updatedAt: false },
  }
);

export const Topic = mongoose.model<ITopic>('Topic', TopicSchema);

