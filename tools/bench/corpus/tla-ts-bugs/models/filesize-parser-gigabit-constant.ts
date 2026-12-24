import filesizeParser from "./package/index.js";

let bits = 0;
let bytes = 0;
let expected = 0;

export const checkGigabit = () => {
  bits = filesizeParser("8Gb");
  bytes = filesizeParser("1GB");
  expected = 1024 ** 3;
};

export const checkTerabit = () => {
  bits = filesizeParser("8Tb");
  bytes = filesizeParser("1TB");
  expected = 1024 ** 4;
};

export const checkKilobit = () => {
  bits = filesizeParser("8Kb");
  bytes = filesizeParser("1KB");
  expected = 1024;
};

export const eightBitsMakeOneByte = () => bits === expected && bytes === expected;
