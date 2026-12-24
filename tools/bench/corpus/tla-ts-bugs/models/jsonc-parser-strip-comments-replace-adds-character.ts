import { stripComments } from "./module.js";

let tested = false;
let source = "";
let text = "";

const replaceComments = (input: string) => {
  source = input;
  text = stripComments(input, "*");
};

export const checkCommentAfterBraces = () => {
  tested = true;
  replaceComments("{} // end");
};

export const checkCommentAtStart = () => {
  tested = true;
  replaceComments("// end");
};

export const replacementKeepsLength = () => !tested || text.length === source.length;
