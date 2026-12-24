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
    { data: { id: "ca", source: "c", target: "a", weight: 1 } },
    { data: { id: "bc", source: "b", target: "c", weight: 1 } },
    { data: { id: "ab", source: "a", target: "b", weight: 1 } },
  ],
});
let cycleWeight = 3;
let cyclesFound = 0;

const search = () => {
  cycleWeight = cy.getElementById("ab").data("weight") + cy.getElementById("bc").data("weight") + 1;
  try {
    const result = cy.elements().bellmanFord({ root: "#a", directed: true, weight: (edge) => edge.data("weight") });
    cyclesFound = result.negativeWeightCycles.length;
  } catch {
    cyclesFound = -1;
  }
};

export const cheapenFirstEdge = () => {
  cy.getElementById("ab").data("weight", -3);
  search();
};

export const cheapenSecondEdge = () => {
  cy.getElementById("bc").data("weight", -3);
  search();
};

export const resetFirstEdge = () => {
  cy.getElementById("ab").data("weight", 1);
  search();
};

export const resetSecondEdge = () => {
  cy.getElementById("bc").data("weight", 1);
  search();
};

export const negativeCycleIsReported = () => cyclesFound === (cycleWeight < 0 ? 1 : 0);
