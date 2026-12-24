const output = console;
Object.defineProperty(globalThis, "console", {
  value: { log: output.log, warn: output.warn, error: output.error },
  writable: true,
  configurable: true
});
const cytoscape = (await import("./module.js")).default;
globalThis.console = output;

let tested = false;
let result = "";
let expected = "";

const measure = (depth) => {
  const cy = cytoscape({ headless: true, elements: [{ data: { id: "p", score: 8 } }] });
  const clusters = cy.nodes().hierarchicalClustering({
    mode: "dendrogram",
    dendrogramDepth: depth,
    attributes: [n => n.data("score")]
  });
  tested = true;
  result = String(clusters[0].length);
  expected = "1";
};

export const uncutTree = () => measure(0);
export const firstSplit = () => measure(1);

export const onlyNodeRetained = () => !tested || result === expected;
