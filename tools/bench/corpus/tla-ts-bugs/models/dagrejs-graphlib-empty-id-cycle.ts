import { Graph } from "./package/lib/graph.ts";
import { findCycles } from "./package/lib/alg/find-cycles.ts";

export const run = (n: number) => {
  const graph = new Graph();
  graph.setEdge("", "");
  for (let i = 0; i < n; i++) graph.setEdge(String(i), String(i));
  return findCycles(graph).length;
};