import locale from "./module.js";

function units(text: string) {
  let encoded = "";
  for (let i = 0; i < text.length; i++) {
    if (i) encoded += " ";
    encoded += String(text.charCodeAt(i));
  }
  return encoded;
}

let tested = false;
let result = "";
let expected = "";

export const forwardFive = () => {
  tested = true;
  result = units(locale.Pagination.nextSomePages.replace("{0}", "5"));
  expected = units("Chuyển tiếp 5 trang");
};

export const backFive = () => {
  tested = true;
  result = units(locale.Pagination.prevSomePages.replace("{0}", "5"));
  expected = units("Quay lại 5 trang");
};

export const nextPage = () => {
  tested = true;
  result = units(locale.Pagination.next);
  expected = units("Trang tiếp theo");
};

export const labelMatchesDirection = () => !tested || result === expected;
