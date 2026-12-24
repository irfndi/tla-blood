import ptPT from "./module.js";

function labelCodes(text: string) {
  let result = "";
  for (let index = 0; index < text.length; index++) {
    if (index > 0) result += ",";
    result += String(text.charCodeAt(index));
  }
  return result;
}

let tested = false;
let result = "";
let expected = "";

export const pageSize = () => {
  tested = true;
  result = labelCodes(ptPT.page_size);
  expected = labelCodes("tamanho da página");
};

export const pageNumber = () => {
  tested = true;
  result = labelCodes(ptPT.page);
  expected = labelCodes("Página");
};

export const portugueseLabel = () => !tested || result === expected;
