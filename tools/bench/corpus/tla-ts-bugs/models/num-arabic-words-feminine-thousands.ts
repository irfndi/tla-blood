import { tafqeet } from "./module.js";

const units = (word: string) => word.split("").map(letter => letter.charCodeAt(0)).join(" ");

let tested = false;
let result = "";
let expected = "";

export const threeThousand = () => {
  tested = true;
  result = units(tafqeet(3000, { feminine: true }));
  expected = units("ثلاثة آلاف");
};

export const three = () => {
  tested = true;
  result = units(tafqeet(3, { feminine: true }));
  expected = units("ثلاث");
};

export const arabicCountAgrees = () => !tested || result === expected;
