import { normalizeCharset } from "./module.js";

let charset = "";
let expected = "";

export const ParseLatin9 = () => {
  charset = normalizeCharset("latin9");
  expected = normalizeCharset("iso-8859-15");
};

export const ParseLatin1 = () => {
  charset = normalizeCharset("latin1");
  expected = normalizeCharset("iso-8859-1");
};

export const decodesLatin9 = () => charset === expected;
