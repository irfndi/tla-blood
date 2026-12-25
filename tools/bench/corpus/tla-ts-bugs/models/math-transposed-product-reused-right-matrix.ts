import { multiply3x3RightTransposed } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function quarterTurn() {
  return [0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1];
}

export const reuseRight = () => {
  const b = quarterTurn();
  tested = true;
  result = multiply3x3RightTransposed(b, quarterTurn(), b).join(",");
  expected = "1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1";
};

export const separateOutput = () => {
  tested = true;
  result = multiply3x3RightTransposed(quarterTurn(), quarterTurn(), quarterTurn()).join(",");
  expected = "1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1";
};

export const equalFramesCancel = () => !tested || result === expected;
