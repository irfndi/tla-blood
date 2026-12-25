import buffer from "./node_modules/buffer/index.js";
import bmp from "./module.js";

Object.defineProperty(globalThis, "Buffer", { value: buffer.Buffer, configurable: true, writable: true });

let tested = false;
let headerBytes = 0;
let pixels = "";

const buildBmp = (headerSize: number) => {
  const body = buffer.Buffer.alloc(8);
  buffer.Buffer.from([0xff, 0x00, 0x00, 0x00, 0x00, 0xff]).copy(body, 0);
  const header = buffer.Buffer.alloc(14 + headerSize);
  header.write("BM", 0, "ascii");
  header.writeUInt32LE(14 + headerSize + body.length, 2);
  header.writeUInt32LE(14 + headerSize, 10);
  header.writeUInt32LE(headerSize, 14);
  header.writeUInt32LE(2, 18);
  header.writeInt32LE(1, 22);
  header.writeUInt16LE(1, 26);
  header.writeUInt16LE(24, 28);
  header.writeUInt32LE(0, 46);
  return buffer.Buffer.concat([header, body]);
};

const decodeWithHeader = (headerSize: number) => {
  const decoded = bmp.decode(buildBmp(headerSize)).data;
  let text = "";
  for (let index = 0; index < 8; index++) text += (index === 0 ? "" : ",") + decoded[index];
  tested = true;
  headerBytes = headerSize;
  pixels = text;
};

export const decodeBitmap = () => decodeWithHeader(124);

export const decodeShortHeader = () => decodeWithHeader(40);

export const reportsPixels = () => !tested || pixels === "0,255,0,0,0,0,0,255";