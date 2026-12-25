import "node:path";

Object.defineProperty(globalThis, "structuredClone", {
  value: (value: unknown) => JSON.parse(JSON.stringify(value)),
  configurable: true,
  writable: true,
});
const { Graph, layout } = await import("./module.js");

let steps = 0;
let hasForwardEdge = true;
let hasReturnEdge = false;
let width = 10;
let leftmost = 0;
let rightmost = 5;

const layOut = () => {
  steps += 1;
  const graph = new Graph().setGraph({}).setDefaultEdgeLabel(() => ({}));
  graph.setNode("a", { width: 10, height: 30 });
  graph.setNode("b", { width: 10, height: 30 });
  if (hasForwardEdge) graph.setEdge("a", "b");
  if (hasReturnEdge) graph.setEdge("b", "a");
  layout(graph);
  width = graph.graph().width;
  leftmost = 0;
  rightmost = 0;
  for (const edge of graph.edges()) {
    for (const point of graph.edge(edge).points) {
      leftmost = Math.min(leftmost, point.x);
      rightmost = Math.max(rightmost, point.x);
    }
  }
};

export const addReturnEdge = () => {
  if (steps >= 3) return;
  hasReturnEdge = true;
  layOut();
};

export const removeReturnEdge = () => {
  if (steps >= 3) return;
  hasReturnEdge = false;
  layOut();
};

export const removeForwardEdge = () => {
  if (steps >= 3) return;
  hasForwardEdge = false;
  layOut();
};

export const addForwardEdge = () => {
  if (steps >= 3) return;
  hasForwardEdge = true;
  layOut();
};

export const edgePointsAreInsideGraph = () => leftmost >= 0 && rightmost <= width;
