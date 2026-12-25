import convertOkhslToOklab from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const saturatedBlack = () => {
  tested = true;
  const c = convertOkhslToOklab({ mode: "okhsl", h: 0, s: 1, l: 0 });
  result = String(c.a) + "," + String(c.b);
  expected = "0,0";
};

export const neutralBlack = () => {
  tested = true;
  const c = convertOkhslToOklab({ mode: "okhsl", h: 0, s: 0, l: 0 });
  result = String(c.a) + "," + String(c.b);
  expected = "0,0";
};

export const blackCoordinates = () => !tested || result === expected;
