import { createEditor, Editor } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const move = (left, right) => {
  const editor = createEditor();
  editor.children = [{ children: [
    { text: left },
    { type: "mention", children: [{ text: "" }] },
    { text: right }
  ] }];
  editor.isInline = n => n.type === "mention";
  editor.isVoid = n => n.type === "mention";
  const point = Array.from(Editor.positions(editor, {
    at: [], unit: "word", isWordCharacter: c => /[a-z]/.test(c)
  }))[1];
  return point.path.join(",") + "@" + point.offset;
};

export const touchingMention = () => {
  tested = true;
  result = move("ab", "cd");
  expected = "0,0@2";
};

export const separatedMention = () => {
  tested = true;
  result = move("ask", " now");
  expected = "0,0@3";
};

export const stepEndsAtWord = () => !tested || result === expected;
