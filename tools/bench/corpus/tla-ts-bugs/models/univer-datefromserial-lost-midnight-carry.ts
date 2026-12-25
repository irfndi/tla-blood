import { dateFromSerial } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const yearEnd = () => {
  tested = true;
  result = String(dateFromSerial(45291.999999999).join(","));
  expected = "2024,1,1,0,0,0";
};

export const midday = () => {
  tested = true;
  result = String(dateFromSerial(45291.5).join(","));
  expected = "2023,12,31,12,0,0";
};

export const calendarMatchesClock = () => !tested || result === expected;
