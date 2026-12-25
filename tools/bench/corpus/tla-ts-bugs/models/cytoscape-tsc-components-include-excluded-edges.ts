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
    { data: { id: "ab", source: "a", target: "b" } },
    { data: { id: "ba", source: "b", target: "a" } },
  ],
});
let steps = 0;
let analysed = 4;
let outside = 0;

const analyse = () => {
  steps += 1;
  const kept = cy.elements().filter((ele) => !ele.data("draft"));
  const result = kept.tarjanStronglyConnected();
  analysed = kept.length;
  outside = 0;
  for (const component of result.components) outside += component.difference(kept).length;
};

export const addDraftEdge = () => {
  if (steps >= 2) return;
  cy.add({ data: { id: "draft" + steps, source: "a", target: "b", draft: true } });
  analyse();
};

export const addEdge = () => {
  if (steps >= 2) return;
  cy.add({ data: { id: "edge" + steps, source: "b", target: "a" } });
  analyse();
};

export const removeReturnEdge = () => {
  if (steps >= 2) return;
  cy.remove("#ba");
  analyse();
};

export const componentsStayInside = () => outside === 0;
