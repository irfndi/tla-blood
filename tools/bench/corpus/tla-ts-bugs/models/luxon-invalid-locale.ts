import { Duration } from "./package/src/luxon.js";

export const run = (n: number) => {
  const parsed = Duration.fromISO("P" + n + "H");
  return Number(parsed.reconfigure({ locale: "fr" }).isValid);
};