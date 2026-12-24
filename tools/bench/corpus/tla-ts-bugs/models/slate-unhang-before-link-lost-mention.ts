import { createEditor, Editor, Range } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const check = (path: number[]) => {
  const editor = createEditor();
  editor.isInline = node => node.type === "link" || node.type === "mention";
  editor.isVoid = node => node.type === "mention";
  editor.children = [
    { children: [
      { text: "Ask " },
      { type: "mention", children: [{ text: "" }] },
      { text: "" },
      { type: "link", children: [{ text: "about it" }] },
      { text: "." }
    ] },
    { children: [{ text: "Next" }] }
  ];
  const range = Editor.unhangRange(editor, {
    anchor: { path: [0, 0], offset: 0 },
    focus: { path, offset: 0 }
  });
  tested = true;
  result = String(Range.includes(range, [0, 1]));
  expected = "true";
};

export const beforeLink = () => {
  check([0, 3, 0]);
};

export const nextParagraph = () => {
  check([1, 0]);
};

export const mentionsStaySelected = () => !tested || result === expected;
