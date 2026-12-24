import bufferModule from "./node_modules/buffer/index.js";
import byline from "./module.js";

Object.defineProperty(globalThis, "Buffer", {
  value: bufferModule.Buffer,
  writable: true,
  configurable: true,
});

let tested = false;
let line = "";
let wholeLine = "";
let didCheckWholeCharacter = false;

const readFirstLine = (chunks) => {
  const stream = new byline.LineStream();
  const lines = [];
  stream.push = (emitted) => {
    lines.push(emitted.toString());
    return true;
  };
  for (const chunk of chunks) stream._transform(bufferModule.Buffer.from(chunk), "buffer", () => {});
  stream._flush(() => {});
  return Array.from(lines[0], (character) => "U+" + character.codePointAt(0).toString(16).toUpperCase()).join(" ");
};

export const checkSplitCharacter = () => {
  tested = true;
  line = readFirstLine([[0x68, 0xc3], [0xa9, 0x0a]]);
};

export const checkWholeCharacter = () => {
  didCheckWholeCharacter = true;
  wholeLine = readFirstLine([[0x68, 0xc3, 0xa9, 0x0a]]);
};

export const decodesAcrossChunks = () =>
  (!tested || line === "U+68 U+E9") && (!didCheckWholeCharacter || wholeLine === "U+68 U+E9");
