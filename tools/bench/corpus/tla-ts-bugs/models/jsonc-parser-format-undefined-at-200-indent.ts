import { applyEdits, format } from "./module.js";

let tested = false;
let innermostLine = "";

const formatNestedArrays = (depth: number) => {
  const source = "[".repeat(depth) + "1" + "]".repeat(depth);
  const formatted = applyEdits(source, format(source, undefined, { tabSize: 4, insertSpaces: true }));
  return (formatted.split("\n").find((line) => line.includes("1")) ?? "").trim();
};

export const checkFiftyLevels = () => {
  tested = true;
  innermostLine = formatNestedArrays(50);
};

export const checkFortyNineLevels = () => {
  tested = true;
  innermostLine = formatNestedArrays(49);
};

export const innermostItemHasOwnLine = () => !tested || innermostLine === "1";
