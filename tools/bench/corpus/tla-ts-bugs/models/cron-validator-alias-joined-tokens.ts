import { isValidCron } from "./module.js";

let tested = false;
let joinedValid = false;
let rangeTested = false;
let rangeValid = false;

export const checkAliases = () => {
  tested = true;
  joinedValid = isValidCron("* * * janfeb *", { alias: true });
};

export const checkAliasRange = () => {
  rangeTested = true;
  rangeValid = isValidCron("* * * jan-feb *", { alias: true });
};

export const rejectsJoinedAliases = () => (!tested || !joinedValid) && (!rangeTested || rangeValid);
