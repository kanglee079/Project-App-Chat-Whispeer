import mongoose, { Schema, Document, Types } from 'mongoose';

export interface IBlock extends Document {
  userId: Types.ObjectId;
  blockedUserId: Types.ObjectId;
  createdAt: Date;
}

const BlockSchema = new Schema<IBlock>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    blockedUserId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
  },
  {
    timestamps: { createdAt: true, updatedAt: false },
  }
);

BlockSchema.index({ userId: 1, blockedUserId: 1 }, { unique: true });

export const Block = mongoose.model<IBlock>('Block', BlockSchema);

