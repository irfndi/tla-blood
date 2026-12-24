import jsonpointer from "./package/jsonpointer.js";

let tested = false;
let token = "";
let json = "";

const setToken = (name: string) => {
  const document = {};
  jsonpointer.set(document, "/a/" + name + "/b", 1);
  tested = true;
  token = name;
  json = JSON.stringify(document);
};

export const checkFractionToken = () => {
  setToken("1.5");
};

export const checkNameToken = () => {
  setToken("x");
};

export const createsObject = () => !tested || json === '{"a":{"' + token + '":{"b":1}}}';
