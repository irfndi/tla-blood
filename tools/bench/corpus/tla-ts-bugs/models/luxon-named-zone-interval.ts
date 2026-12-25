import { DateTime, Interval } from "./package/src/luxon.js";

export const run = (n: number) => {
  const start = DateTime.fromISO("2024-01-01", { zone: "Europe/Paris" });
  const text = Interval.after(start, { days: n }).toISO({ extendedZone: true });
  const interval = Interval.fromISO(text, { setZone: true });
  return interval.isValid ? interval.length("hours") : 0;
};