import groupBy from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const countImmediately = () => {
  tested = true;
  const groups = groupBy(x => x)(["A", "B", "A"]);
  result = Array.from(groups, g => g.key + Array.from(g).length).join(",");
  expected = "A2,B1";
};

export const collectFirst = () => {
  tested = true;
  const groups = groupBy(x => x)(["A", "B", "A"]);
  result = Array.from(groups).map(g => g.key + Array.from(g).length).join(",");
  expected = "A2,B1";
};

export const everyDepotCounted = () => !tested || result === expected;
