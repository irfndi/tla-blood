import { createTruncatedConeVertices } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function centerY(top: boolean) {
  const p = createTruncatedConeVertices(2, 1, 2, 4, 1, top, false).position;
  for (let i = 0; i < p.length; i += 3) {
    if (p[i] === 0 && p[i + 2] === 0) return String(p[i + 1]);
  }
  return "none";
}

export const topOnly = () => {
  tested = true;
  result = centerY(true);
  expected = "1";
};

export const openEnds = () => {
  tested = true;
  result = centerY(false);
  expected = "none";
};

export const capMatchesRequest = () => !tested || result === expected;
