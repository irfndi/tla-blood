import { serialize, deserialize } from "./package/esm/index.js";

let tested = false;
let byteLength = 0;
let first = 0;
let fullTested = false;
let fullByteLength = 0;

export const clonePartialView = () => {
  tested = true;
  const buffer = Uint8Array.from([10, 20, 30, 40]).buffer;
  const copy = deserialize(serialize(new DataView(buffer, 1, 2)));
  byteLength = copy.byteLength;
  first = copy.getUint8(0);
};

export const cloneFullView = () => {
  fullTested = true;
  const buffer = Uint8Array.from([10, 20, 30, 40]).buffer;
  fullByteLength = deserialize(serialize(new DataView(buffer))).byteLength;
};

export const viewKeepsItsBytes = () =>
  (!tested || (byteLength === 2 && first === 20)) && (!fullTested || fullByteLength === 4);
