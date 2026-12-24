import { selectFirst } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const stockQuota = () => {
  let total = 0;
  tested = true;
  result = String(selectFirst([{ units: 3 }, { units: 4 }], row => {
    total += row.units;
    return total >= 5 ? total : undefined;
  }));
  expected = "7";
};

export const singleDelivery = () => {
  tested = true;
  result = String(selectFirst([{ units: 7 }], row => row.units, row => row.units >= 5));
  expected = "7";
};

export const firstTotalMatches = () => !tested || result === expected;
