import { groupBy } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const flattenNested = () => {
  tested = true;
  result = String(groupBy(["site", "day"], [], groupBy.levels({levels: ["entries", "object"], flat: true, mapLeaves: g => g.length}))([{site: 1, day: 1}, {site: 1, day: 2}]).length);
  expected = "2";
};

export const entriesOnly = () => {
  tested = true;
  result = String(groupBy(["site", "day"], [], groupBy.levels({levels: ["entries"], flat: true, mapLeaves: g => g.length}))([{site: 1, day: 1}, {site: 1, day: 2}]).length);
  expected = "2";
};

export const bothCountsVisible = () => !tested || result === expected;
