import { format } from "./module.js";

let tested = false;
let label = "";
let result = 0;
let expectedLabel = "";

export const threeDigitCount = () => {
  tested = true;
  label = format(100, { truncate: 2 });
  result = label.length;
  expectedLabel = "..";
};

export const twoDigitCount = () => {
  tested = true;
  label = format(99, { truncate: 2 });
  result = label.length;
  expectedLabel = "99";
};

export const fitsCounter = () => !tested || (result === 2 && label === expectedLabel);
