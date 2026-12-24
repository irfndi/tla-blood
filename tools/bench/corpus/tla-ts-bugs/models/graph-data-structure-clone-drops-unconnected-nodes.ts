import { Graph, cloneGraph } from "./module.js";

let tested = false;
let nodeCount = 0;

export const cloneLoneNode = () => {
  tested = true;
  const graph = new Graph<string>().addNode("a").addEdge("b", "c");
  nodeCount = cloneGraph(graph).nodes.size;
};

export const cloneConnected = () => {
  tested = true;
  const graph = new Graph<string>().addEdge("a", "b").addEdge("b", "c");
  nodeCount = cloneGraph(graph).nodes.size;
};

export const cloneKeepsNodes = () => !tested || nodeCount === 3;
