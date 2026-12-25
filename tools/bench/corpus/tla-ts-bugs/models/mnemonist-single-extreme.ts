import Heap from "./package/heap.js";

export const run = (n: number) => Heap.nsmallest(n, []).length;