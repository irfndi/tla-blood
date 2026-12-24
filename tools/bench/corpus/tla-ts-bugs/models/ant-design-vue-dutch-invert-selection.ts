import nl from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const invertSelection = () => {
  tested = true;
  result = nl.Table.selectInvert;
  expected = "Keer selectie om";
};

export const clearSelection = () => {
  tested = true;
  result = nl.Table.selectNone;
  expected = "Maak selectie leeg";
};

export const selectionLabel = () => !tested || result === expected;
