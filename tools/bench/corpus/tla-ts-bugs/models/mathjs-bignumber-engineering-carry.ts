import { createBigNumberClass } from "./module.js";

import { format } from "./package/src/utils/string.js";

const BigNumber = createBigNumberClass({config: {precision: 64}});

let tested = false;
let result = "";
let expected = "";

export const almostOne = () => {
  tested = true;
  result = format(new BigNumber("0.9999"), {notation: "engineering", precision: 3});
  expected = "1.00e+0";
};

export const oneMilli = () => {
  tested = true;
  result = format(new BigNumber("0.001"), {notation: "engineering", precision: 3});
  expected = "1.00e-3";
};

export const normalizedLabel = () => !tested || result === expected;
