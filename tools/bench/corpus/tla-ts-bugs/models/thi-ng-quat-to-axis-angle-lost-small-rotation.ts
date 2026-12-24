import { quatFromAxisAngle, quatToAxisAngle } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fineRotation = () => {
  tested = true;
  result = String(Math.round(Number(quatToAxisAngle(quatFromAxisAngle([0, 0, 1], 1e-8))[1]) * 1000000000));
  expected = "10";
};

export const quarterTurn = () => {
  tested = true;
  result = String(Math.round(Number(quatToAxisAngle(quatFromAxisAngle([0, 0, 1], Math.PI / 2))[1]) * 1000000000));
  expected = "1570796327";
};

export const rotationSurvives = () => !tested || result === expected;
