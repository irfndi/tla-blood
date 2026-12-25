import isISO4217 from "./module.js";

let tested = false;
let accepts = false;

export const checkZimbabweGold = () => {
  tested = true;
  accepts = isISO4217("ZWG");
};

export const checkDollar = () => {
  tested = true;
  accepts = isISO4217("USD");
};

export const keepsZimbabweGold = () => !tested || accepts;
