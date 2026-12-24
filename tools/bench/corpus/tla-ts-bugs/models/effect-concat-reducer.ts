import { makeReducerConcat } from "./package/packages/effect/src/Array.ts";

export const run = (n: number) => {
  const batches = Array.from({ length: n }, (_, index) => [index]);
  return makeReducerConcat<number>().combineAll(batches);
};