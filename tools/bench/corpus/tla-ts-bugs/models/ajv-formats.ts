import { fullFormats } from "./module.js";

let tested = false;
let isEarlier = false;

export const compare = (index: 0 | 1 | 2 | 3) => {
  const times = [
    "1969-12-31T23:59:58Z",
    "1969-12-31T23:59:59Z",
    "1970-01-01T00:00:00Z",
    "1970-01-01T00:00:01Z",
    "1970-01-01T00:00:02Z",
  ];
  isEarlier = fullFormats["date-time"].compare(times[index], times[index + 1]) < 0;
  tested = true;
};

export const ordersSeconds = () => !tested || isEarlier;