import { positionItems, forcedBreak } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const offset = (width) => {
  const items = [
    {type: "box", width: 5},
    {type: "glue", width: 1, stretch: 0, shrink: 0},
    {type: "box", width: 3},
    forcedBreak()
  ];
  return String(positionItems(items, width, [0, 3])[1].xOffset);
};

export const spareRoom = () => {
  tested = true;
  result = offset(10);
  expected = "6";
};

export const exactFit = () => {
  tested = true;
  result = offset(9);
  expected = "6";
};

export const fixedGap = () => !tested || result === expected;
