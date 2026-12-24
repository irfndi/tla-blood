import { CalendarResourceStringsRO } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function units(text: string) {
  let value = "";
  for (let i = 0; i < text.length; ++i) {
    value += (i === 0 ? "" : ".") + String(text.charCodeAt(i));
  }
  return value;
}

export const rangeStart = () => {
  tested = true;
  result = units(CalendarResourceStringsRO.calendar_range_label_start);
  expected = units("Început");
};

export const rangeEnd = () => {
  tested = true;
  result = units(CalendarResourceStringsRO.calendar_range_label_end);
  expected = units("Sfârșit");
};

export const labelMatchesEndpoint = () => !tested || result === expected;
