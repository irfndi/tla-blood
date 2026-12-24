import paths from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const redrawBar = () => {
  tested = true;
  const source = new paths.default();
  source.rect(0, 0, 2, 2);
  source.rect(50, 0, 10, 2);
  source.beginPath();
  source.rect(0, 0, 8, 2);
  const target = new paths.default();
  target.appendPath(source);
  result = String(target.getBoundingRect().width);
  expected = "8";
};

export const freshBar = () => {
  tested = true;
  const source = new paths.default();
  source.rect(0, 0, 8, 2);
  const target = new paths.default();
  target.appendPath(source);
  result = String(target.getBoundingRect().width);
  expected = "8";
};

export const widthMatchesBar = () => !tested || result === expected;
