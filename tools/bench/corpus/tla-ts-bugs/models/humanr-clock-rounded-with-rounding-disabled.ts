import { duration } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const completedSeconds = () => {
  tested = true;
  result = duration(59999, { style: "clock", round: false });
  expected = "0:59";
};

export const nearestSecond = () => {
  tested = true;
  result = duration(59999, { style: "clock" });
  expected = "1:00";
};

export const clockHonorsRounding = () => !tested || result === expected;
