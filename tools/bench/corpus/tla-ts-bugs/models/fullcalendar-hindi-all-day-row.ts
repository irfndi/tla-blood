import hi from "./module.js";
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

export const allDayRow = () => {
  tested = true;
  result = units(hi.allDayText);
  expected = "2346,2370,2352,2375,32,2342,2367,2344";
};

export const dayView = () => {
  tested = true;
  result = units(hi.dayText);
  expected = "2342,2367,2344";
};

export const labelMatchesDuration = () => !tested || result === expected;
