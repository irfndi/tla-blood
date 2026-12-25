import sl from "./package/ui/lang/sl.js";

let tested = false;
let result = "";
let expected = "";

export const selectBatch = () => {
  tested = true;
  result = sl.table.selectedRecords(102);
  expected = "102 izbrani vrstici.";
};

export const selectPair = () => {
  tested = true;
  result = sl.table.selectedRecords(2);
  expected = "2 izbrani vrstici.";
};

export const selectionMatchesCount = () => !tested || result === expected;
