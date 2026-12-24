import { stackY } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const unequalPanels = () => {
  const data = [1, 2, 3, 4];
  const m = stackY({offset: "center", y: data});
  m.transform(data, [[0, 1], [2, 3]]);
  const starts = m.y1.transform();
  tested = true;
  result = String(Math.min(starts[0], starts[1], starts[2], starts[3]));
  expected = "0";
};

export const equalPanels = () => {
  const data = [1, 2, 2, 1];
  const m = stackY({offset: "center", y: data});
  m.transform(data, [[0, 1], [2, 3]]);
  const starts = m.y1.transform();
  tested = true;
  result = String(Math.min(starts[0], starts[1], starts[2], starts[3]));
  expected = "0";
};

export const lowestStart = () => !tested || result === expected;
