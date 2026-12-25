import { eachMinuteOfInterval } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const newestFirst = () => {
  tested = true;
  result = eachMinuteOfInterval({start: 946684920000, end: 946684830000}).map(Number).join(",");
  expected = "946684920000,946684860000,946684800000";
};

export const oldestFirst = () => {
  tested = true;
  result = eachMinuteOfInterval({start: 946684830000, end: 946684920000}).map(Number).join(",");
  expected = "946684800000,946684860000,946684920000";
};

export const minuteStartsMatch = () => !tested || result === expected;
