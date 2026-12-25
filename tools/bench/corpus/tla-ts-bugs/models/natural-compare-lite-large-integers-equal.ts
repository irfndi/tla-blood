import naturalCompare from "./package/index.js";

let order = 0;
let expected = 0;

export const check = () => {
  order = naturalCompare("file9007199254740992", "file9007199254740993");
  expected = -1;
};

export const checkSmall = () => {
  order = naturalCompare("file2", "file10");
  expected = -1;
};

export const holds = () => order === expected;
