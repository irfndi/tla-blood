import { Interval } from "./package/src/luxon.js";

export const run = (n: number) => {
  const intervals = Array.from({ length: n + 1 }, (_, index) =>
    Interval.fromDateTimes(new Date(3 * index), new Date(3 * index + 1))
  );
  return Interval.merge(intervals).map(part => [+part.start, +part.end]);
};