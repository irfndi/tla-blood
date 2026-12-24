import { template } from "./package/src/string.ts";

export const run = (n: number) => template("{{label}}", { label: "$&".repeat(n) }).length;