import replaceAll from "./package/replaceAll.js";

let tested = false;
let text = "";

export const checkReplaceAll = () => {
  tested = true;
  text = replaceAll("1.2.3", ".", "-");
};

export const checkPlainFind = () => {
  tested = true;
  text = replaceAll("1a2a3", "a", "-");
};

export const matchesFindLiterally = () => !tested || text === "1-2-3";
