import { toString as formatSeconds, subtract } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const earlySample = () => {
  tested = true;
  result = String(formatSeconds(subtract({ sec: 0, nsec: 0 }, { sec: 0, nsec: 250000000 }), true));
  expected = "-0.250000000";
};

export const lateSample = () => {
  tested = true;
  result = String(formatSeconds(subtract({ sec: 0, nsec: 250000000 }, { sec: 0, nsec: 0 }), true));
  expected = "0.250000000";
};

export const signedSecondsMatch = () => !tested || result === expected;
