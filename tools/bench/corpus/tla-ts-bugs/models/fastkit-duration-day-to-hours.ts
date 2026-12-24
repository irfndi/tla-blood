import { Duration } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const hoursInDay = () => {
  tested = true;
  result = String(Duration.days(1).hours);
  expected = "24";
};

export const minutesInDay = () => {
  tested = true;
  result = String(Duration.days(1).minutes);
  expected = "1440";
};

export const dayConversionsMatch = () => !tested || result === expected;
