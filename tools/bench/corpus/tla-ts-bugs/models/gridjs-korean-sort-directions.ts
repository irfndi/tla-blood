import { koKR } from "./module.js";

const units = (text: string) => text.split("").map(character => character.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const ascending = () => {
  tested = true;
  result = units(koKR.sort.sortAsc);
  expected = units("오름차순 정렬");
};

export const descending = () => {
  tested = true;
  result = units(koKR.sort.sortDesc);
  expected = units("내림차순 정렬");
};

export const nextPage = () => {
  tested = true;
  result = units(koKR.pagination.next);
  expected = units("다음");
};

export const labelMatchesAction = () => !tested || result === expected;
