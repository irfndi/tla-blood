import { Rectangle } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const offsetOrigin = () => {
  if (tested) return;
  tested = true;
  const r = new Rectangle(100, 100, 40, 20);
  r.origin.set(20, 10);
  result = String(r.clone().origin.x);
  expected = "20";
};

export const defaultOrigin = () => {
  if (tested) return;
  tested = true;
  const r = new Rectangle(100, 100, 40, 20);
  result = String(r.clone().origin.x);
  expected = "0";
};

export const keepsOrigin = () => !tested || result === expected;
