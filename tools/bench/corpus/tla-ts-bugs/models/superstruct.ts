import { coerce, create, number, set, string } from "./module.js";

let tested = false;
let size = 0;
let hasNumber = false;

export const convert = (hasString: boolean, hasBoth: boolean) => {
  const input = new Set([hasString ? "1" : 1]);
  if (hasBoth) input.add(hasString ? 1 : "1");
  const choice = coerce(number(), string(), Number);
  const result = create(input, set(choice));
  tested = true;
  size = result.size;
  hasNumber = result.has(1);
};

export const keepsOneChoice = () => !tested || (size === 1 && hasNumber);
