import rewritePattern from "./module.js";

let tested = false;
let pattern = "";
let readmePattern = "";
let didCheckReference = false;

export const checkReferenceBeforeDigit = () => {
  tested = true;
  pattern = rewritePattern("(?<year>\\d{4})-\\k<year>0", "", { namedGroups: "transform" });
};

export const checkReference = () => {
  didCheckReference = true;
  readmePattern = rewritePattern("(?<name>.)\\k<name>", "", { namedGroups: "transform" });
};

export const referenceStaysSeparate = () =>
  (!tested || pattern === "(\\d{4})-(?:\\1)0") &&
  (!didCheckReference || readmePattern === "(.)\\1");