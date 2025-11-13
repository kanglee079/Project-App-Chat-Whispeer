import mongoose, { Schema, Document, Types } from 'mongoose';

export interface IAIMessage {
  role: 'user' | 'assistant';
  content: string;
  createdAt: Date;
}

export interface IAIChatSession extends Document {
  userId: Types.ObjectId;
  messages: IAIMessage[];
  createdAt: Date;
  updatedAt: Date;
}

const AIMessageSchema = new Schema<IAIMessage>(
  {
    role: {
      type: String,
      enum: ['user', 'assistant'],
      required: true,
    },
    content: {
      type: String,
      required: true,
    },
    createdAt: {
      type: Date,
      default: Date.now,
    },
  },
  { _id: false }
);

const AIChatSessionSchema = new Schema<IAIChatSession>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      unique: true,
    },
    messages: {
      type: [AIMessageSchema],
      default: [],
    },
  },
  {
    timestamps: true,
  }
);

export const AIChatSession = mongoose.model<IAIChatSession>(
  'AIChatSession',
  AIChatSessionSchema
);

