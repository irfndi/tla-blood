import bufferModule from "./node_modules/buffer/index.js";
import Parser from "./package/jsonparse.js";

Object.defineProperty(globalThis, "Buffer", {
  value: bufferModule.Buffer,
  writable: true,
  configurable: true,
});

let tested = false;
let value = "";
let error = "";
let wholeValue = "";
let didCheckWholeCharacter = false;

const parseChunks = (chunks) => {
  const parser = new Parser();
  let emitted = "";
  let failure = "";
  parser.onValue = function (item) {
    if (this.stack.length === 1) emitted = item;
  };
  parser.onError = (caught) => {
    failure = String(caught.message);
  };
  for (const chunk of chunks) {
    if (failure === "") parser.write(chunk);
  }
  return [
    Array.from(emitted, (character) => "U+" + character.codePointAt(0).toString(16).toUpperCase()).join(" "),
    failure,
  ];
};

export const checkSplitCharacter = () => {
  tested = true;
  const result = parseChunks([
    Buffer.from('["'),
    Buffer.from([0xe2]),
    Buffer.from([0x82]),
    Buffer.from([0xac]),
    Buffer.from('"]'),
  ]);
  value = result[0];
  error = result[1];
};

export const checkWholeCharacter = () => {
  didCheckWholeCharacter = true;
  wholeValue = parseChunks([Buffer.from('["'), Buffer.from([0xe2, 0x82, 0xac]), Buffer.from('"]')])[0];
};

export const keepsSplitCharacter = () =>
  (!tested || value === "U+20AC") && (!didCheckWholeCharacter || wholeValue === "U+20AC");
