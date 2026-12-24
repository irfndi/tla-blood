import sliceAnsi from "./package/index.js";

let slice = "";
let expected = "";

export const checkBoldDim = () => {
  const styled = "\u001B[1m\u001B[2mbold dim\u001B[22m\u001B[22m";
  slice = JSON.stringify(sliceAnsi(styled, 0, 4));
  expected = JSON.stringify("\u001B[1m\u001B[2mbold\u001B[22m");
};

export const checkBold = () => {
  const styled = "\u001B[1mbold dim\u001B[22m";
  slice = JSON.stringify(sliceAnsi(styled, 0, 4));
  expected = JSON.stringify("\u001B[1mbold\u001B[22m");
};

export const checkDim = () => {
  const styled = "\u001B[2mbold dim\u001B[22m";
  slice = JSON.stringify(sliceAnsi(styled, 0, 4));
  expected = JSON.stringify("\u001B[2mbold\u001B[22m");
};

export const sliceKeepsBold = () => slice === expected;
