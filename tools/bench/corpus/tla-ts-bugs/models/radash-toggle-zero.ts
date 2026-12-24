import { toggle } from "./package/src/array.ts";

export const run = (n: number) => toggle(Array.from({ length: n + 1 }, (_, index) => index), 0).length;