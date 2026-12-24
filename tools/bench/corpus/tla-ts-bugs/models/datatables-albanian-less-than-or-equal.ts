import language from "./module.js";

const units = (value: string) => value.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const atMost = () => {
  tested = true;
  result = units(language.searchBuilder.conditions.number.lte);
  expected = units("më i/e vogël ose i/e barabartë me");
};

export const atLeast = () => {
  tested = true;
  result = units(language.searchBuilder.conditions.number.gte);
  expected = units("më i/e madh/e ose i/e barabartë me");
};

export const inclusiveLimitsMatchDirection = () => !tested || result === expected;
