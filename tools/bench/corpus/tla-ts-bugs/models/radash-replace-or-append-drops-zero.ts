import { replaceOrAppend } from "./module.js";

let tested = false;
let replaced = "";
let appended = "";
let replacedNine = "";
let didReplaceWithNine = false;

export const replaceWithZero = () => {
  tested = true;
  replaced = replaceOrAppend([1, 2, 3], 0, (item) => item === 2).join(",");
  appended = replaceOrAppend([1, 2, 3], 0, (item) => item === 9).join(",");
};

export const replaceWithNine = () => {
  didReplaceWithNine = true;
  replacedNine = replaceOrAppend([1, 2, 3], 9, (item) => item === 2).join(",");
};

export const zeroIsReplacedOrAppended = () =>
  (!tested || (replaced === "1,0,3" && appended === "1,2,3,0")) &&
  (!didReplaceWithNine || replacedNine === "1,9,3");
