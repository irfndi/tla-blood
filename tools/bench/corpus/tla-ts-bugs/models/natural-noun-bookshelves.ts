import NounInflector from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const compound = () => {
  tested = true;
  result = new NounInflector().pluralize("bookshelf");
  expected = "bookshelves";
};

export const simple = () => {
  tested = true;
  result = new NounInflector().pluralize("shelf");
  expected = "shelves";
};

export const correctNoun = () => !tested || result === expected;
