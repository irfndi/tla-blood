import { Time } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const longTurn = () => {
  tested = true;
  result = String(new Time(9, 45).cycle("minute", 90).minute);
  expected = "15";
};

export const shortTurn = () => {
  tested = true;
  result = String(new Time(9, 45).cycle("minute", 30).minute);
  expected = "15";
};

export const sameMinute = () => !tested || result === expected;
