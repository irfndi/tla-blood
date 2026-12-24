import ini from "./module.js";

let value = "";
let parsed = "";

const roundtrip = (text: string) => {
  value = text;
  parsed = ini.parse(ini.stringify({ key: text })).key;
};

export const RoundtripValue = () => roundtrip("\\\\server\\share\\data");

export const RoundtripSemicolonPath = () => roundtrip("C:\\logs\;archive");

export const RoundtripPlainValue = () => roundtrip("a;b");

export const noTruncatedValue = () => parsed === value;
