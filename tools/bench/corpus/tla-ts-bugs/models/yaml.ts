import { createScalarToken } from "./module.js";

let tested = false;
let style = "";
let hasByteOrderMark = false;
let matchesSource = false;

export const save = (hasMark: boolean, isKey: boolean) => {
  const text = hasMark ? "\uFEFFname" : "name";
  const token = createScalarToken(text, { implicitKey: isKey, indent: 0, type: "PLAIN" });
  tested = true;
  style = token.type;
  hasByteOrderMark = hasMark;
  matchesSource = token.source === (hasMark ? '"\uFEFFname"' : "name");
};

export const keepsText = () =>
  !tested || (matchesSource && style === (hasByteOrderMark ? "double-quoted-scalar" : "scalar"));
