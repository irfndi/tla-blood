import te from "./module.js";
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

export const monthGrid = () => {
  tested = true;
  result = units(te.el.datepicker.monthTablePrompt);
  expected = "3112,3142,3122,3112,3137,32,3086,3074,3098,3137,3093,3147,3125,3105,3134,3112,3135,3093,3135,32,3116,3134,3107,3074,32,3093,3136,3122,3137,32,3118,3120,3135,3119,3137,32,3086,3074,3103,3120,3149,32,3081,3114,3119,3147,3095,3135,3074,3098,3074,3105,3135";
};

export const monthForward = () => {
  tested = true;
  result = units(te.el.datepicker.nextMonth);
  expected = "3108,3110,3137,3114,3120,3135,32,3112,3142,3122";
};

export const matchesCalendarControl = () => !tested || result === expected;
