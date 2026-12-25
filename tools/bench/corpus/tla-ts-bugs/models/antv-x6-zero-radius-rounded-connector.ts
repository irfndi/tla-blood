import { rounded } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const squareCorner = () => {
  tested = true;
  result = String(rounded({ x: 0, y: 0 }, { x: 30, y: 30 }, [{ x: 30, y: 0 }], { radius: 0, raw: true }).segments[1].end.x);
  expected = "30";
};

export const smallFillet = () => {
  tested = true;
  result = String(rounded({ x: 0, y: 0 }, { x: 30, y: 30 }, [{ x: 30, y: 0 }], { radius: 5, raw: true }).segments[1].end.x);
  expected = "25";
};

export const lineReachesBend = () => !tested || result === expected;
