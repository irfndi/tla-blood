import { createEditor, Editor } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const check = (skipLabel: boolean) => {
  const editor = createEditor();
  editor.children = [
    { type: "label", children: [{ text: "Name" }] },
    { children: [{ text: "" }] }
  ];
  editor.isSelectable = node => !skipLabel || node.type !== "label";
  const point = Editor.after(editor, [0]);
  tested = true;
  result = point ? point.path.join(".") + "/" + String(point.offset) : "undefined";
  expected = "1.0/0";
};

export const fixedLabel = () => {
  check(true);
};

export const editableLabel = () => {
  check(false);
};

export const reachesAnswer = () => !tested || result === expected;
