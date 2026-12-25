import "node:path";

const hostConsole = console;
Object.defineProperty(globalThis, "console", {
  value: { warn: () => {}, error: () => {}, trace: () => {}, log: (text: string) => hostConsole.log(text) },
  configurable: true,
  writable: true,
});
const cytoscape = (await import("./module.js")).default;

const cy = cytoscape({
  headless: true,
  elements: [
    { data: { id: "a" } },
    { data: { id: "b" } },
    { data: { id: "c" } },
    { data: { id: "ab", source: "a", target: "b" } },
    { data: { id: "ba", source: "b", target: "a" } },
    { data: { id: "bc", source: "b", target: "c" } },
  ],
});
let isAExcluded = false;
let isCExcluded = false;
let rankTotal = 1000;

const rank = () => {
  const withoutA = isAExcluded ? cy.elements().not("#a") : cy.elements();
  const ranked = isCExcluded ? withoutA.not("#c") : withoutA;
  try {
    const result = ranked.pageRank();
    let total = 0;
    for (const node of ranked.nodes().toArray()) total += result.rank(node);
    rankTotal = Math.round(total * 1000);
  } catch {
    rankTotal = -1;
  }
};

export const excludeA = () => {
  if (isCExcluded) return;
  isAExcluded = true;
  rank();
};

export const includeA = () => {
  isAExcluded = false;
  rank();
};

export const excludeC = () => {
  if (isAExcluded) return;
  isCExcluded = true;
  rank();
};

export const includeC = () => {
  isCExcluded = false;
  rank();
};

export const ranksSumToOne = () => rankTotal === 1000;
