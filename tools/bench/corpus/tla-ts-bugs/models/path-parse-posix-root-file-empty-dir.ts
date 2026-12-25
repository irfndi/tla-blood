import pathParse from "./package/index.js";

let tested = false;
let dir = "";
let nestedDir = "";
let didCheckNestedFile = false;

export const checkRootFile = () => {
  tested = true;
  dir = pathParse.posix("/file.txt").dir;
};

export const checkNestedFile = () => {
  didCheckNestedFile = true;
  nestedDir = pathParse.posix("/home/file.txt").dir;
};

export const rootFileHasRootDir = () =>
  (!tested || dir === "/") && (!didCheckNestedFile || nestedDir === "/home");
