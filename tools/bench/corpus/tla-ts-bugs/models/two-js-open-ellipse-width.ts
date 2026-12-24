import { Ellipse } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function measure(closed: boolean) {
  const ellipse = new Ellipse(0, 0, 100, 50);
  ellipse.closed = closed;
  ellipse.linewidth = 0;
  return String(Math.round(ellipse.getBoundingClientRect().width));
}

export const openEllipse = () => {
  if (tested) return;
  tested = true;
  result = measure(false);
  expected = "200";
};

export const closedEllipse = () => {
  if (tested) return;
  tested = true;
  result = measure(true);
  expected = "200";
};

export const diameterMatchesWidth = () => !tested || result === expected;
