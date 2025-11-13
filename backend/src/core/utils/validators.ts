export const validateRequired = (value: any, fieldName: string): void => {
  if (value === undefined || value === null || value === '') {
    throw new Error(`${fieldName} is required`);
  }
};

export const validateStringLength = (
  value: string,
  fieldName: string,
  min: number,
  max: number
): void => {
  if (value.length < min || value.length > max) {
    throw new Error(`${fieldName} must be between ${min} and ${max} characters`);
  }
};

export const validateObjectId = (id: string, fieldName: string): void => {
  if (!/^[0-9a-fA-F]{24}$/.test(id)) {
    throw new Error(`${fieldName} must be a valid ObjectId`);
  }
};

