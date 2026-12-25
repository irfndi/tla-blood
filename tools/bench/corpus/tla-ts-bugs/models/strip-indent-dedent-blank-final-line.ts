import { dedent } from "./package/index.js";

let tested = false;
let result = "";
let expected = "";

export const withoutNewline = () => {
  tested = true;
  result = dedent("  \n  ");
  expected = "";
};

export const withNewline = () => {
  tested = true;
  result = dedent("  \n  \n");
  expected = "";
};

export const blankNoteIsEmpty = () => !tested || result === expected;
