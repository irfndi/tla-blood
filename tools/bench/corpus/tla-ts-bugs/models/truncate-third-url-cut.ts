import truncate from "./package/truncate.js";

let text = "";
let single = "";
let didCheckThreeUrls = false;
let didCheckOneUrl = false;

export const checkThreeUrls = () => {
  didCheckThreeUrls = true;
  text = truncate("http://a.co http://b.co http://c.com", 35, { ellipsis: "..." });
};

export const checkOneUrl = () => {
  didCheckOneUrl = true;
  single = truncate("1234 http://google.com hey :)", 6, { ellipsis: "..." });
};

export const urlBeforeCutStaysWhole = () =>
  (!didCheckThreeUrls || text === "http://a.co http://b.co http://c.com") &&
  (!didCheckOneUrl || single === "1234 http://google.com...");