import disjoint from "./package/src/disjoint.js";

export const run = (n: number) => Number(disjoint([new Date(n)], [new Date(n)]));