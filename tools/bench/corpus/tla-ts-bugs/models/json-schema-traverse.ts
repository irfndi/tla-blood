import traverse from "./package/index.js";

let pointer = "";
let expected = "";

export const visit = (key: "name" | "a/b" | "a~b") => {
  expected = key === "name" ? "/name" : key === "a/b" ? "/a~1b" : "/a~0b";
  traverse({ [key]: {} }, { allKeys: true }, (_schema: unknown, path: string) => {
    pointer = path;
  });
};

export const escapesPointer = () => pointer === expected;