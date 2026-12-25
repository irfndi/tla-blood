import Kenat from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const eraStart = () => {
  tested = true;
  result = new Kenat({ year: 1, month: 1, day: 1 }).formatWithWeekday("english");
  expected = "Wednesday, Meskerem 1 1";
};

export const modernNewYear = () => {
  tested = true;
  result = new Kenat({ year: 2016, month: 1, day: 1 }).formatWithWeekday("english");
  expected = "Tuesday, Meskerem 1 2016";
};

export const weekdayMatchesDate = () => !tested || result === expected;
