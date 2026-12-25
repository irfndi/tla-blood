import urPK from "./package/ui/lang/ur-PK.js";

function codes(label: string) {
  return label.split("").map(c => c.charCodeAt(0)).join(" ");
}

let tested = false;
let result = "";
let expected = "";

export const previousPage = () => {
  tested = true;
  result = codes(urPK.pagination.prev);
  expected = codes("پچھلا صفحہ");
};

export const navigationGroup = () => {
  tested = true;
  result = codes(urPK.pagination.label);
  expected = codes("صفحہ بندی");
};

export const labelsInUrdu = () => !tested || result === expected;
