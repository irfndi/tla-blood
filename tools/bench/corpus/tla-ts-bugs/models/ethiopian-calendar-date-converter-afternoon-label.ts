import { EthDateTime } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const afterNoon = () => {
  tested = true;
  result = new EthDateTime(2012, 8, 1, 12, 30).toString();
  expected = "Meyazya 1, 2012, 12:30:00 p.m.";
};

export const beforeNoon = () => {
  tested = true;
  result = new EthDateTime(2012, 8, 1, 11, 30).toString();
  expected = "Meyazya 1, 2012, 11:30:00 a.m.";
};

export const clockMatchesHour = () => !tested || result === expected;
