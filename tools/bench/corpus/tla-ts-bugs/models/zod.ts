import { number } from "./module.js";

let isEven = true;
let isAccepted = true;

export const validate = (offset: 0 | 1 | 2 | 3) => {
  const value = 2 ** 50 + offset;
  isAccepted = number().multipleOf(2).safeParse(value).success;
  isEven = offset % 2 === 0;
};

export const acceptsOnlyEven = () => isAccepted === isEven;