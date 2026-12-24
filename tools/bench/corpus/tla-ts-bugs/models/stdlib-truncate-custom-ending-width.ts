import truncate from "./module.js";

let tested = false;
let result = "";
let expected = "";

const units = (text: string) => {
  let codes = "";
  for (let i = 0; i < text.length; i++) {
    codes += (i ? "," : "") + text.charCodeAt(i);
  }
  return codes;
};

export const twoSlots = () => {
  tested = true;
  result = units(truncate("Melody", 2, "🎵…"));
  expected = units("🎵…");
};

export const threeSlots = () => {
  tested = true;
  result = units(truncate("Melody", 3, "🎵…"));
  expected = units("M🎵…");
};

export const completeEnding = () => !tested || result === expected;
