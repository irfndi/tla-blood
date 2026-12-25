import { phaseAngleEcliptic } from "./package/src/moonillum.js";
import { Coord, illuminated } from "./package/src/base.js";

let tested = false;
let result = "";
let expected = "";

export const newMoon = () => {
  tested = true;
  const moon = new Coord(0, 0, 384400);
  const sun = new Coord(0, 0, 149600000);
  result = String(illuminated(phaseAngleEcliptic(moon, sun)));
  expected = "0";
};

export const fullMoon = () => {
  tested = true;
  const moon = new Coord(Math.PI, 0, 384400);
  const sun = new Coord(0, 0, 149600000);
  result = String(illuminated(phaseAngleEcliptic(moon, sun)));
  expected = "1";
};

export const visibleFraction = () => !tested || result === expected;
