import { fromDMS, toDMS } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const clockwise = () => {
  tested = true;
  result = String(fromDMS(...toDMS(-73.5)));
  expected = "-73.5";
};

export const counterclockwise = () => {
  tested = true;
  result = String(fromDMS(...toDMS(73.5)));
  expected = "73.5";
};

export const rotationPreserved = () => !tested || result === expected;
