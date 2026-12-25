import { createEditor, Editor } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const count = (highlight) => {
  const editor = createEditor();
  editor.children = [{ highlight, children: [
    { text: "North", highlight: true },
    { text: " Star" }
  ] }];
  return String(Array.from(Editor.nodes(editor, {
    at: [], universal: true, match: n => n.highlight === true
  })).length);
};

export const highlightedParagraph = () => {
  tested = true;
  result = count(true);
  expected = "2";
};

export const plainParagraph = () => {
  tested = true;
  result = count(false);
  expected = "0";
};

export const countMatchesCoverage = () => !tested || result === expected;
