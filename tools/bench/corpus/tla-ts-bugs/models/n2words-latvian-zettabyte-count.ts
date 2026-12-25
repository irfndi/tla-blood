import { toCardinal } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zettabyte = () => {
  tested = true;
  result = toCardinal("1000000000000000000000");
  expected = "sekstiljons";
};

export const exabyte = () => {
  tested = true;
  result = toCardinal("1000000000000000000");
  expected = "kvintiljons";
};

export const latvianByteCount = () => !tested || result === expected;
