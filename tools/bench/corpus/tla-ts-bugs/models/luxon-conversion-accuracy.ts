import { Duration } from "./package/src/luxon.js";

export const run = (n: number) => {
  const years = Duration.fromObject({ years: n });
  const accurate = years.reconfigure({ conversionAccuracy: "longterm" });
  return Math.round(accurate.as("days") * 400);
};