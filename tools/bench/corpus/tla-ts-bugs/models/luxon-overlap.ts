import { DateTime, Interval } from "./module.js";

let overlaps = false;
let hasLength = false;

export const check = (minutes: 0 | 1, reverse: boolean) => {
  const start = DateTime.utc(2024, 1, 1, 9);
  const meeting = Interval.after(start, { hours: 1 });
  const entry = Interval.after(start.plus({ minutes: 30 }), { minutes });
  overlaps = reverse ? entry.overlaps(meeting) : meeting.overlaps(entry);
  hasLength = minutes > 0;
};

export const sharesTime = () => overlaps === hasLength;
