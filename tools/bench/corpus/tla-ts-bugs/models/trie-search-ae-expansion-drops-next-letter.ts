import TrieSearch from "./package/src/TrieSearch.js";

let tested = false;
let matches = -1;

const countMatches = (key: string, query: string) => {
  const trie = new TrieSearch("key");
  trie.add({ key });
  return trie.search(query).length;
};

export const searchAeSpelling = () => {
  tested = true;
  matches = countMatches("gr\u00e6n", "graen");
};

export const searchOSpelling = () => {
  tested = true;
  matches = countMatches("gr\u00f6n", "gron");
};

export const plainSpellingFindsItem = () => !tested || matches === 1;
