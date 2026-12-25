import { formatQuantity } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const sixFifths = () => {
  tested = true;
  result = formatQuantity(6 / 5, { tolerance: 0 });
  expected = "1 1/5";
};

export const oneFifth = () => {
  tested = true;
  result = formatQuantity(1 / 5, { tolerance: 0 });
  expected = "1/5";
};

export const exactFifths = () => !tested || result === expected;
