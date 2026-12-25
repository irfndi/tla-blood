import { normalize } from "./module.js";

let normalized = "";
let expected = "";

export const checkLeadingCompression = () => {
  normalized = normalize("http://[::2:3:4:5:6:7:8]/");
  expected = "http://[0:2:3:4:5:6:7:8]/";
};

export const checkHostCase = () => {
  normalized = normalize("HTTP://EXAMPLE.com/");
  expected = "http://example.com/";
};

export const normalizesToBracketedHost = () => normalized === expected;
