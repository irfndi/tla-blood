import { SVGPathData } from "./module.js";

let tested = false;
let path = "";

export const rotateVerticalLine = () => {
  tested = true;
  path = new SVGPathData("M10 10V50").matrix(0, 1, -1, 0, 0, 0).encode();
};

export const rotateLine = () => {
  tested = true;
  path = new SVGPathData("M10 10L10 50").matrix(0, 1, -1, 0, 0, 0).encode();
};

export const rotatesQuarterTurn = () => !tested || path === "M-10 10L-50 10";