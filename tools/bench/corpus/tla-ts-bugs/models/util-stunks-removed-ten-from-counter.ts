import { abbreviate } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const hundredths = () => {
  tested = true;
  result = abbreviate(1150, { display: 2 });
  expected = "1.15K";
};

export const halfThousand = () => {
  tested = true;
  result = abbreviate(1500, { display: 2 });
  expected = "1.5K";
};

export const labelMatchesCount = () => !tested || result === expected;
