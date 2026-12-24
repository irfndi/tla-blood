import { Color } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const faintRed = () => {
  tested = true;
  result = new Color([255, 0, 0, 1 / 255]).clone().hexString();
  expected = "#FF000001";
};

export const opaqueRed = () => {
  tested = true;
  result = new Color([255, 0, 0, 1]).clone().hexString();
  expected = "#F00";
};

export const copyKeepsColor = () => !tested || result === expected;
