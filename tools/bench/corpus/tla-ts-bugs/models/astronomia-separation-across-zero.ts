import { sep } from "./package/src/angle.js";
import { Coord } from "./package/src/base.js";

let tested = false;
let result = "";
let expected = "";

export const acrossZero = () => {
  tested = true;
  result = String(Math.round(sep(new Coord(359.95 * Math.PI / 180, 0), new Coord(0.05 * Math.PI / 180, 0)) * 10800 / Math.PI));
  expected = "6";
};

export const awayFromZero = () => {
  tested = true;
  result = String(Math.round(sep(new Coord(9.95 * Math.PI / 180, 0), new Coord(10.05 * Math.PI / 180, 0)) * 10800 / Math.PI));
  expected = "6";
};

export const sixArcminutes = () => !tested || result === expected;
