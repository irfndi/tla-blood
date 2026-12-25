import naturalCompare from "./package/natural-compare.js";

let tested = false;
let result = 0;
let plainTested = false;
let plainResult = 0;

export const compareDottedI = () => {
  tested = true;
  result = naturalCompare("İb", "İa", { caseInsensitive: true });
};

export const comparePlainI = () => {
  plainTested = true;
  plainResult = naturalCompare("Ib", "ia", { caseInsensitive: true });
};

export const comparesWholeString = () =>
  (!tested || result > 0) && (!plainTested || plainResult > 0);
