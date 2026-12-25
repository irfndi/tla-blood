import { cellId, unpackId } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lastColumn = () => {
  tested = true;
  const cell = unpackId(cellId(0, 1, 16384));
  result = [cell.sheet, cell.row, cell.col].join(",");
  expected = "0,1,16384";
};

export const previousColumn = () => {
  tested = true;
  const cell = unpackId(cellId(0, 1, 16383));
  result = [cell.sheet, cell.row, cell.col].join(",");
  expected = "0,1,16383";
};

export const addressPreserved = () => !tested || result === expected;
