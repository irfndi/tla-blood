import truncateMiddle from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const markerOnly = () => {
  tested = true;
  result = truncateMiddle("Sales", 3);
  expected = "...";
};

export const firstLetter = () => {
  tested = true;
  result = truncateMiddle("Sales", 4);
  expected = "S...";
};

export const wideColumn = () => {
  tested = true;
  result = truncateMiddle("Sales", 6);
  expected = "Sales";
};

export const labelFitsColumn = () => !tested || result === expected;
