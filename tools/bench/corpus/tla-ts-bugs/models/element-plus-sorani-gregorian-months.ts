import ckb from "./package/packages/locale/lang/ckb.ts";

const units = (text: string) => {
  let encoded = "";
  for (let i = 0; i < text.length; i++) {
    if (i > 0) encoded += " ";
    encoded += String(text.charCodeAt(i));
  }
  return encoded;
};

let tested = false;
let result = "";
let expected = "";

export const januaryHeader = () => {
  tested = true;
  result = units(ckb.el.datepicker.month1);
  expected = units("کانوونی دووەم");
};

export const januaryCell = () => {
  tested = true;
  result = units(ckb.el.datepicker.months.jan);
  expected = units("کانوونی دووەم");
};

export const sundayHeader = () => {
  tested = true;
  result = units(ckb.el.datepicker.weeksFull.sun);
  expected = units("یەکشەممە");
};

export const labelsMatchCalendar = () => !tested || result === expected;
