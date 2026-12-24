import asJsonObject from "./package/lib/accessors/json-object.js";

let tested = false;
let result = "";
let expected = "";

export const checkNumber = () => {
  tested = true;
  expected = "error: should be a parseable JSON Object";
  try {
    result = "value: " + JSON.stringify(asJsonObject("42"));
  } catch (error) {
    result = "error: " + error.message;
  }
};

export const checkObject = () => {
  tested = true;
  expected = 'value: {"answer":42}';
  result = "value: " + JSON.stringify(asJsonObject('{"answer":42}'));
};

export const objectAccessorRejectsNumber = () => !tested || result === expected;
