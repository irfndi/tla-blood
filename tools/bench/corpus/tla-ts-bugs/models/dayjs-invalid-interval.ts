import dayjs from "./package/src/index.js";
import isBetween from "./package/src/plugin/isBetween/index.js";

dayjs.extend(isBetween);

export const run = (n: number) => {
  const middle = dayjs(n);
  return Number(dayjs(null).isBetween(0, 2 * n, "millisecond", "[]"))
    + Number(middle.isBetween(null, 2 * n, "millisecond", "[]"))
    + Number(middle.isBetween(0, null, "millisecond", "[]"));
};