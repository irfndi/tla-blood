import StreamSearch from "./package/lib/sbmh.js";
import buffer from "./node_modules/buffer/index.js";

Object.defineProperty(globalThis, "Buffer", { value: buffer.Buffer, writable: true, configurable: true });

let tested = false;
let parts = "";
let expected = "";

const searchChunks = (second: string) => {
  const pieces = [];
  let text = "";
  const search = new StreamSearch(buffer.Buffer.from("-->"), (isMatch, data, start, end) => {
    if (data) text += data.toString("latin1", start, end);
    if (isMatch) {
      pieces.push(text, "MATCH");
      text = "";
    }
  });
  for (const chunk of ["<!-- a --", second]) search.push(buffer.Buffer.from(chunk));
  search.destroy();
  pieces.push(text);
  parts = pieces.join("|");
};

export const check = () => {
  tested = true;
  expected = "<!-- a -|MATCH|b";
  searchChunks("->b");
};

export const checkAligned = () => {
  tested = true;
  expected = "<!-- a |MATCH|b";
  searchChunks(">b");
};

export const holds = () => !tested || parts === expected;
