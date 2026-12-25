import parser from "./package/index.js";

let tested = false;
let reread = "";
let expected = "";

const rereadValue = (value: string) => {
  const editor = parser.createEditor();
  editor.set("dir", value);
  tested = true;
  reread = parser.parse(editor.toString()).dir;
  expected = value;
};

export const checkBackslash = () => {
  rereadValue("C:\\temp\\new");
};

export const checkPlainValue = () => {
  rereadValue("temp/new");
};

export const keepsBackslash = () => !tested || reread === expected;
