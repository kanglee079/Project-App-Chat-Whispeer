import mongoose, { Schema, Document } from 'mongoose';

export interface IUser extends Document {
  email?: string; // Optional - only for registered users
  password?: string; // Optional - only for registered users
  nickname: string;
  avatarUrl: string;
  bio: string;
  isPro: boolean;
  proExpireAt: Date | null;
  coins: number;
  createdAt: Date;
  updatedAt: Date;
  banned: boolean;
  isAnonymous: boolean; // true for anonymous users, false for registered
}

const UserSchema = new Schema<IUser>(
  {
    email: {
      type: String,
      sparse: true,
      unique: true,
      lowercase: true,
      trim: true,
    },
    password: {
      type: String,
      select: false, // Don't return password by default
    },
    nickname: {
      type: String,
      required: true,
      trim: true,
      maxlength: 50,
    },
    avatarUrl: {
      type: String,
      required: true,
      default: 'https://api.dicebear.com/7.x/avataaars/svg?seed=default',
    },
    bio: {
      type: String,
      default: '',
      maxlength: 200,
    },
    isPro: {
      type: Boolean,
      default: false,
    },
    proExpireAt: {
      type: Date,
      default: null,
    },
    coins: {
      type: Number,
      default: 100, // Starting coins
      min: 0,
    },
    banned: {
      type: Boolean,
      default: false,
    },
    isAnonymous: {
      type: Boolean,
      default: true,
    },
  },
  {
    timestamps: true,
  }
);

UserSchema.index({ email: 1 });

export const User = mongoose.model<IUser>('User', UserSchema);

