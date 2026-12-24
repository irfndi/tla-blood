import { he } from "./module.js";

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

export const negativeAnswer = () => {
  tested = true;
  result = codeUnits(he.aria.falseLabel);
  expected = "1500,1488,32,1504,1499,1493,1503";
};

export const noAnswer = () => {
  tested = true;
  result = codeUnits(he.aria.nullLabel);
  expected = "1500,1488,32,1504,1489,1495,1512";
};

export const answerMatchesState = () => !tested || result === expected;
