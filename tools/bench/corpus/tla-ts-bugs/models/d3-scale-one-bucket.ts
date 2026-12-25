import quantize from "./package/src/quantize.js";

export const run = (n: number) => quantize().domain([0, n]).range(["all"]).invertExtent("all")[1] ?? -1;