import { SolarMonth } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lastRow = () => {
  tested = true;
  result = String(SolarMonth.fromYm(2023, 1).getWeeks(1)[5].getFirstDayInMonth().toYmd());
  expected = "2023-01-30";
};

export const priorRow = () => {
  tested = true;
  result = String(SolarMonth.fromYm(2023, 1).getWeeks(1)[4].getFirstDayInMonth().toYmd());
  expected = "2023-01-23";
};

export const januaryRowStart = () => !tested || result === expected;
