import CBOR from "./package/cbor.js";

let tested = false;
let decoded = "";
let ascii = "";
let didCheckAsciiText = false;

const listCodePoints = (text) =>
  Array.from(text, (character) =>
    "U+" + character.codePointAt(0).toString(16).toUpperCase().padStart(4, "0"),
  ).join(" ");

export const checkText = () => {
  tested = true;
  decoded = listCodePoints(CBOR.decode(CBOR.encode("\uFF01A")));
};

export const checkAsciiText = () => {
  didCheckAsciiText = true;
  ascii = listCodePoints(CBOR.decode(CBOR.encode("A!")));
};

export const roundTripsText = () =>
  (!tested || decoded === "U+FF01 U+0041") && (!didCheckAsciiText || ascii === "U+0041 U+0021");
