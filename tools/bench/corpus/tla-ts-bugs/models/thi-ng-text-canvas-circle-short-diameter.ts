import { beginClip, canvas, circle, endClip, formatCanvas, getAt } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const solidMarker = () => {
  tested = true;
  const c = canvas(5, 5);
  circle(c, 2, 2, 2, "#", true);
  result = formatCanvas(c).split("\n")[2];
  expected = "#####";
};

export const outlineMarker = () => {
  tested = true;
  const c = canvas(5, 5);
  circle(c, 2, 2, 2, "#", false);
  result = formatCanvas(c).split("\n")[2];
  expected = "#   #";
};

export const repaintRightEdge = () => {
  tested = true;
  const c = canvas(5, 5, 2);
  circle(c, 2, 2, 2, "#", false, 5);
  beginClip(c, 4, 0, 1, 5);
  circle(c, 2, 2, 2, "#", true, 5);
  endClip(c);
  result = [0, 1, 2, 3, 4].map((y) => getAt(c, 4, y) >>> 16).join(",");
  expected = "2,5,5,5,2";
};

export const diameterMatchesRadius = () => !tested || result === expected;
