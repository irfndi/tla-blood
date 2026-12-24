import { toOrdinal } from "./module.js";

toOrdinal(1);
const codes = (text: string) => text.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const thirtyThousandth = () => {
  tested = true;
  result = codes(toOrdinal(30000));
  expected = codes("Тридесетхиляден");
};

export const tenThousandth = () => {
  tested = true;
  result = codes(toOrdinal(10000));
  expected = codes("Десетхиляден");
};

export const rankMatchesTicket = () => !tested || result === expected;
