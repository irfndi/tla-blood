import { kk } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function codes(text: string) {
  let output = "";
  for (let i = 0; i < text.length; i++) {
    output += (i === 0 ? "" : ",") + String(text.charCodeAt(i));
  }
  return output;
}

export const advanceHour = () => {
  tested = true;
  result = codes(kk.nextHour);
  expected = "1050,1077,1083,1077,1089,1110,32,1089,1072,1171,1072,1090";
};

export const rewindHour = () => {
  tested = true;
  result = codes(kk.prevHour);
  expected = "1040,1083,1076,1099,1187,1171,1099,32,1089,1072,1171,1072,1090";
};

export const advanceSecond = () => {
  tested = true;
  result = codes(kk.nextSecond);
  expected = "1050,1077,1083,1077,1089,1110,32,1089,1077,1082,1091,1085,1076";
};

export const matchesClockStep = () => !tested || result === expected;
