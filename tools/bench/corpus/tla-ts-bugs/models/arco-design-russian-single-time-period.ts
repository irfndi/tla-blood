import ruRU from "./module.js";
function units(text: string) {
  let value = "";
  for (let index = 0; index < text.length; index++) {
    if (index > 0) value += ",";
    value += String(text.charCodeAt(index));
  }
  return value;
}

let tested = false;
let result = "";
let expected = "";

export const singleTime = () => {
  tested = true;
  result = units(ruRU.TimePicker.placeholder);
  expected = "1042,1099,1073,1077,1088,1080,1090,1077,32,1074,1088,1077,1084,1103";
};

export const timeButton = () => {
  tested = true;
  result = units(ruRU.DatePicker.selectTime);
  expected = "1042,1099,1073,1077,1088,1080,1090,1077,32,1074,1088,1077,1084,1103";
};

export const rangeStart = () => {
  tested = true;
  result = units(ruRU.TimePicker.placeholders[0]);
  expected = "1042,1088,1077,1084,1103,32,1085,1072,1095,1072,1083,1072";
};

export const promptMatchesMode = () => !tested || result === expected;
