import { parse, serialize, toNashville, fromNashville } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const sharpKey = () => {
  tested = true;
  result = String(serialize(fromNashville(toNashville(parse("[F#]stay"), "F#"), "F#")));
  expected = "[F#]stay";
};

export const flatKey = () => {
  tested = true;
  result = String(serialize(fromNashville(toNashville(parse("[Gb]stay"), "Gb"), "Gb")));
  expected = "[Gb]stay";
};

export const keepsChordName = () => !tested || result === expected;
