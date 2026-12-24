import { snake } from "./package/src/string.ts";

export const run = (n: number) => snake(Array(n).fill("part2").join(" "), { splitOnNumber: true }).split("_2").length - 1;