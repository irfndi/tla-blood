import locale from "./module.js";

function labelCodes(label: string) {
  let codes = "";
  for (let i = 0; i < label.length; i++) {
    if (i > 0) codes += ",";
    codes += String(label.charCodeAt(i));
  }
  return codes;
}

let tested = false;
let result = "";
let expected = "";

export const backFive = () => {
  tested = true;
  result = labelCodes(locale.Pagination.prev_5);
  expected = labelCodes("Өмнөх 5 хуудас");
};

export const backThree = () => {
  tested = true;
  result = labelCodes(locale.Pagination.prev_3);
  expected = labelCodes("Өмнөх 3 хуудас");
};

export const forwardFive = () => {
  tested = true;
  result = labelCodes(locale.Pagination.next_5);
  expected = labelCodes("Дараагийн 5 хуудас");
};

export const forwardThree = () => {
  tested = true;
  result = labelCodes(locale.Pagination.next_3);
  expected = labelCodes("Дараагийн 3 хуудас");
};

export const jumpMatchesDirectionAndCount = () => !tested || result === expected;
