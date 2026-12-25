import { RRule, datetime } from "./module.js";

let tested = false;
let expected = "";
let text = "";

export const checkWeekdayStrings = () => {
  tested = true;
  expected = "DTSTART:20250217T230000Z\nRRULE:FREQ=WEEKLY;COUNT=3;BYDAY=MO,TU";
  text = new RRule({
    freq: RRule.WEEKLY,
    count: 3,
    dtstart: datetime(2025, 2, 17, 23),
    byweekday: ["MO", "TU"],
  }).toString();
};

export const checkWeekdayObjects = () => {
  tested = true;
  expected = "DTSTART:20250217T230000Z\nRRULE:FREQ=WEEKLY;COUNT=3;BYDAY=MO,TU";
  text = new RRule({
    freq: RRule.WEEKLY,
    count: 3,
    dtstart: datetime(2025, 2, 17, 23),
    byweekday: [RRule.MO, RRule.TU],
  }).toString();
};

export const serializesWeekdays = () => !tested || text === expected;