import ca from "./module.js";

function codeUnits(label: string) {
  let text = "";
  for (let i = 0; i < label.length; i++) {
    if (i) text += ",";
    text += String(label.charCodeAt(i));
  }
  return text;
}

let tested = false;
let result = "";
let expected = "";

export const selectedItems = () => {
  tested = true;
  result = codeUnits(ca.Transfer.selected);
  expected = "65,114,116,105,99,108,101,115,32,115,101,108,101,99,99,105,111,110,97,116,115,58,32,36,123,116,111,116,97,108,125";
};

export const availableItems = () => {
  tested = true;
  result = codeUnits(ca.Transfer.total);
  expected = "84,111,116,97,108,32,100,39,97,114,116,105,99,108,101,115,58,32,36,123,116,111,116,97,108,125";
};

export const paginationTotal = () => {
  tested = true;
  result = codeUnits(ca.Pagination.total);
  expected = "84,111,116,97,108,32,100,101,32,112,224,103,105,110,101,115,58,32,36,123,116,111,116,97,108,125";
};

export const countTemplateMatches = () => !tested || result === expected;
