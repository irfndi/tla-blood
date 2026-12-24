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
    { data: { id: "bc", source: "b", target: "c" } },
  ],
});
let isAExcluded = false;
let isCExcluded = false;
let closenessOfB = 1;

const measure = () => {
  const withoutA = isAExcluded ? cy.elements().not("#a") : cy.elements();
  const analysed = isCExcluded ? withoutA.not("#c") : withoutA;
  try {
    closenessOfB = analysed.closenessCentralityNormalized().closeness("#b");
  } catch {
    closenessOfB = -1;
  }
};

export const excludeA = () => {
  if (isCExcluded) return;
  isAExcluded = true;
  measure();
};

export const includeA = () => {
  isAExcluded = false;
  measure();
};

export const excludeC = () => {
  if (isAExcluded) return;
  isCExcluded = true;
  measure();
};

export const includeC = () => {
  isCExcluded = false;
  measure();
};

export const middleNodeIsClosest = () => closenessOfB === 1;
