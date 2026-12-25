import { extractIBAN } from "./module.js";

let tested = false;
let wanted = "";
let account = "";

export const extractFinnishAccount = () => {
  tested = true;
  wanted = "none";
  account = extractIBAN("FI2112345600000785").accountNumber ?? "none";
};

export const extractDutchAccount = () => {
  tested = true;
  wanted = "0417164300";
  account = extractIBAN("NL91 ABNA 0417 1643 00").accountNumber ?? "none";
};

export const accountNumberIsNotCountryLetter = () => !tested || account === wanted;
