import { assign } from "./package/src/object.ts";

export const run = (n: number) => {
  const options = Array.from({ length: n }, (_, index) => [`option${index}`, index]);
  return assign({}, Object.fromEntries(options));
};