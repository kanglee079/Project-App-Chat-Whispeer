import mongoose, { Schema, Document, Types } from 'mongoose';

export interface IPost extends Document {
  topicId: Types.ObjectId;
  userId: Types.ObjectId;
  content: string;
  tags: string[];
  likeCount: number;
  commentCount: number;
  createdAt: Date;
  updatedAt: Date;
  isDeleted: boolean;
}

const PostSchema = new Schema<IPost>(
  {
    topicId: {
      type: Schema.Types.ObjectId,
      ref: 'Topic',
      required: true,
    },
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    content: {
      type: String,
      required: true,
      maxlength: 5000,
    },
    tags: {
      type: [String],
      default: [],
    },
    likeCount: {
      type: Number,
      default: 0,
      min: 0,
    },
    commentCount: {
      type: Number,
      default: 0,
      min: 0,
    },
    isDeleted: {
      type: Boolean,
      default: false,
    },
  },
  {
    timestamps: true,
  }
);

PostSchema.index({ topicId: 1, createdAt: -1 });
PostSchema.index({ userId: 1 });

export const Post = mongoose.model<IPost>('Post', PostSchema);

