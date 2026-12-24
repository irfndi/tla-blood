import { Repeat } from "./module.js";

let count = 1;
let isEqual = true;
let hasRed = true;

export const repeat = (copies: 1 | 2 | 0) => {
  count = copies;
  const rows = Repeat("red", copies);
  isEqual = rows.equals(Repeat("red", 1));
  hasRed = rows.includes("red");
};

export const respectsCount = () =>
  isEqual === (count === 1) && hasRed === (count > 0);