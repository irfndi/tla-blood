import { createEditor, Editor, Text } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const count = (type) => {
  const editor = createEditor();
  editor.children = [{ type, children: [{ text: "" }] }];
  editor.isVoid = n => n.type === "image";
  return String(Array.from(Editor.levels(editor, { at: [0, 0], match: Text.isText, voids: false })).length);
};

export const imageSelection = () => {
  tested = true;
  result = count("image");
  expected = "0";
};

export const paragraphSelection = () => {
  tested = true;
  result = count("paragraph");
  expected = "1";
};

export const textCountMatchesSelection = () => !tested || result === expected;
