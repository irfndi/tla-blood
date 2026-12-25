import { pullAt } from "./package/src/array/pullAt.ts";

export const run = (n: number) => {
  const values = Array.from({ length: n }, (_, index) => index);
  pullAt(values, [-n - 1]);
  return values.length;
};