import { Coord, Earth76 } from "./package/src/globe.js";

let tested = false;
let result = "";
let expected = "";

export const sameSite = () => {
  tested = true;
  result = String(Earth76.distance(new Coord(0.5, 1), new Coord(0.5, 1)));
  expected = "0";
};

export const quarterEquator = () => {
  tested = true;
  result = String(Math.round(Earth76.distance(new Coord(0, 0), new Coord(0, Math.PI / 2))));
  expected = "10019";
};

export const surfaceDistance = () => !tested || result === expected;
