import subset from "./package/ranges/subset.js";

let tested = false;
let isSubset = false;

export const checkWildcardSuperset = () => {
  tested = true;
  isSubset = subset("<2.0.0", "*") && subset("<=1.2.3", "*");
};

export const checkBoundedRange = () => {
  tested = true;
  isSubset = subset(">=1.0.0 <2.0.0", "*");
};

export const allowsEverySubset = () => !tested || isSubset;