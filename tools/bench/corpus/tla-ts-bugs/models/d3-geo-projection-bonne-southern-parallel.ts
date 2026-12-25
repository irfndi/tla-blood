import project from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const southernParallel = () => {
  const p = project().parallel(-30).center([0, -30]);
  tested = true;
  result = String(Math.round(p.invert(p([20, -30]))[1]));
  expected = "-30";
};

export const northernParallel = () => {
  const p = project().parallel(30).center([0, 30]);
  tested = true;
  result = String(Math.round(p.invert(p([20, 30]))[1]));
  expected = "30";
};

export const latitudeMatches = () => !tested || result === expected;
