import { utcFormat, utcParse } from "./package/src/index.js";

export const run = (n: number) => {
  const text = utcFormat("%Q")(new Date(-n));
  const parsed = utcParse("%Q")(text);
  return parsed ? parsed.getTime() : 0;
};