import fill from "./module.js";

let tested = false;
let source = "";
let value = "";

export const checkPaddedNegativeStep = () => {
  tested = true;
  source = fill("-04", "04", 2, { toRegex: true });
  value = fill("-04", "04", 2)[0];
};

export const checkPlainNegativeStep = () => {
  tested = true;
  source = fill("-4", "4", 2, { toRegex: true });
  value = fill("-4", "4", 2)[0];
};

export const regexMatchesFirstValue = () =>
  !tested || new RegExp("^(?:" + source + ")$").test(value);