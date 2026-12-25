import zhHant from "./module.js";

const units = (text: string) => text.split("").map(character => character.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const sortAscending = () => {
  tested = true;
  result = units(zhHant.dataTable.ariaLabel.activateAscending);
  expected = units("點擊以升序排列。");
};

export const removeSort = () => {
  tested = true;
  result = units(zhHant.dataTable.ariaLabel.activateNone);
  expected = units("點擊以移除排序方式。");
};

export const labelMatchesAction = () => !tested || result === expected;
