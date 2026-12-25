import wordwrap from "./package/index.js";

let tested = false;
let lineCount = 0;
let fourthLine = "";
let shortFirstParagraph = false;
let output = "";

export const wrapParagraphs = () => {
  tested = true;
  shortFirstParagraph = false;
  const lines = wordwrap.lines("one two three four five six\n\nsecond paragraph here", { width: 10 });
  lineCount = lines.length;
  fourthLine = lines[3];
  output = JSON.stringify(lines);
};

export const wrapShortFirstParagraph = () => {
  tested = true;
  shortFirstParagraph = true;
  const lines = wordwrap.lines("one two\n\nsecond paragraph here", { width: 10 });
  lineCount = lines.length;
  fourthLine = lines[3];
  output = JSON.stringify(lines);
};

export const keepsParagraphBreak = () => !tested || (shortFirstParagraph
  ? lineCount === 5 && fourthLine === "paragraph" && output === '["one two","","second","paragraph","here"]'
  : lineCount === 7 && fourthLine === "" && output === '["one two","three four","five six","","second","paragraph","here"]');
