import { toCurrency } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneFils = () => {
  tested = true;
  result = toCurrency(1.01);
  expected = "One Dirham And One Fils Only";
};

export const twoFils = () => {
  tested = true;
  result = toCurrency(1.02);
  expected = "One Dirham And Two Fils Only";
};

export const amountUsesFils = () => !tested || result === expected;
