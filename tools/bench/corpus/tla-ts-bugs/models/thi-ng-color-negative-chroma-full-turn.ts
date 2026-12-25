import { lchMaxLumaChroma } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fullTurn = () => {
  tested = true;
  result = String(lchMaxLumaChroma(1).c);
  expected = "0.84";
};

export const zeroTurns = () => {
  tested = true;
  result = String(lchMaxLumaChroma(0).c);
  expected = "0.84";
};

export const wheelCloses = () => !tested || result === expected;
