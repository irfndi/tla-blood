import convert from "./module.js";

let ink = 100;
let gray = 0;

export const print = (level: 0 | 25 | 50 | 75 | 100) => {
  ink = convert.gray.cmyk(level)[3];
  gray = level;
};

export const matchesGray = () => ink + gray === 100;