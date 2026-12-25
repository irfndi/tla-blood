import { intervalToDuration } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const thirteenMonths = () => {
  tested = true;
  result = JSON.stringify(intervalToDuration({ start: new Date(2020, 1, 29), end: new Date(2021, 2, 29) }));
  expected = "{\"years\":1,\"months\":1}";
};

export const oneMonth = () => {
  tested = true;
  result = JSON.stringify(intervalToDuration({ start: new Date(2020, 1, 29), end: new Date(2020, 2, 29) }));
  expected = "{\"months\":1}";
};

export const exactMonths = () => !tested || result === expected;
