import { Angle } from "./package/src/sexagesimal.js";

let tested = false;
let result = "";
let expected = "";

export const roundUp = () => {
  tested = true;
  result = new Angle(false, 9, 59, 59).toDegString(2).split("°")[0];
  expected = "10";
};

export const wholeDegrees = () => {
  tested = true;
  result = new Angle(false, 10, 0, 0).toDegString(2).split("°")[0];
  expected = "10";
};

export const tenDegrees = () => !tested || result === expected;
