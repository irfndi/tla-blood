import { chunksOf, range } from "./package/src/NonEmptyArray.ts";

export const run = (n: number) => chunksOf(1)(range(1, n));