import getSlug from "./package/lib/speakingurl.js";

let tested = false;
let text = "";

export const checkCustomArray = () => {
  tested = true;
  text = getSlug("50", { custom: ["."] });
};

export const checkNoCustom = () => {
  tested = true;
  text = getSlug("50");
};

export const treatsArrayAsAllowedCharacters = () => !tested || text === "50";
