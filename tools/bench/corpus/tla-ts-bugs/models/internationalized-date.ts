import { parseAbsolute } from "./module.js";

const HostDate = Date;
class FixedDate extends HostDate {
  constructor(...values: [number?]) {
    super(values.length === 0 ? 0 : values[0]);
  }
}
Object.defineProperty(globalThis, "Date", { value: FixedDate, configurable: true, writable: true });

let minutes = 0;
let expected = 0;

export const convert = (east: boolean, zeroHour: boolean) => {
  const offset = zeroHour ? 30 : 210;
  const text = (east ? "+" : "-") + (zeroHour ? "00:30" : "03:30");
  const utc = parseAbsolute("2024-01-01T12:00:00" + text, "UTC");
  minutes = utc.hour * 60 + utc.minute;
  expected = 12 * 60 + (east ? -offset : offset);
};

export const appliesWholeOffset = () => minutes === expected;
