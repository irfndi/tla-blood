import { ToWords } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneTenth = () => {
  tested = true;
  result = encodeURIComponent(new ToWords().convert("0.1", { currency: true }));
  expected = "%DB%8C%DA%A9%20%D8%AF%D9%87%D9%85%20%D8%AA%D9%88%D9%85%D8%A7%D9%86";
};

export const fourTenths = () => {
  tested = true;
  result = encodeURIComponent(new ToWords().convert("0.4", { currency: true }));
  expected = "%DA%86%D9%87%D8%A7%D8%B1%20%D8%AF%D9%87%D9%85%20%D8%AA%D9%88%D9%85%D8%A7%D9%86";
};

export const fractionIsInTomans = () => !tested || result === expected;
