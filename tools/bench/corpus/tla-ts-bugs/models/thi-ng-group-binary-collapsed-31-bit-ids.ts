import { groupBinary, reduce } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const wideIds = () => {
  tested = true;
  const tree = reduce(groupBinary(31, x => x), [0, 1073741824]);
  result = Object.keys(tree).sort().join("");
  expected = "lr";
};

export const shortIds = () => {
  tested = true;
  const tree = reduce(groupBinary(2, x => x), [0, 2]);
  result = Object.keys(tree).sort().join("");
  expected = "lr";
};

export const bothBranches = () => !tested || result === expected;
