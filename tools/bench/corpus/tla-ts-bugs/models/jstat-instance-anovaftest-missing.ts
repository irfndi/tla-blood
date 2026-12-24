import jStat from "./package/dist/jstat.js";

let tested = false;
let instance = "";
let fromStatic = "";
let expected = "";

export const runInstanceAnova = () => {
  expected = "0.03410942312636123";
  tested = true;
  const groups = jStat([[1, 2, 3], [4, 5, 7]]);
  instance = typeof groups.anovaftest === "function" ? String(groups.anovaftest()) : "missing";
  fromStatic = String(jStat.anovaftest([1, 2, 3], [4, 5, 7]));
};

export const runInstanceScore = () => {
  expected = "10";
  tested = true;
  const groups = jStat([[1, 2, 3], [4, 5, 7]]);
  instance = String(groups.anovafscore());
  fromStatic = String(jStat.anovafscore([1, 2, 3], [4, 5, 7]));
};

export const instanceMatchesStatic = () => !tested || (instance === fromStatic && instance === expected);
