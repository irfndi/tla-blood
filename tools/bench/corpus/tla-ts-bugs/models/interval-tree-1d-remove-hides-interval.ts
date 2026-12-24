import createIntervalTree from "./module.js";

let tested = false;
let wanted = "";
let found = "";

const queryAfterRemove = (removed: number) => {
  tested = true;
  const intervals = [[9, 9], [5, 8], [4, 4], [5, 5], [3, 6]];
  const tree = createIntervalTree();
  for (const interval of intervals) {
    tree.insert(interval);
  }
  tree.remove(intervals[removed]);
  const visited: number[][] = [];
  tree.queryPoint(6, (interval: number[]) => {
    visited.push(interval);
  });
  visited.sort((left, right) => left[0] - right[0]);
  found = JSON.stringify(visited);
  wanted = JSON.stringify(
    intervals
      .filter((interval, index) => index !== removed && interval[0] <= 6 && 6 <= interval[1])
      .sort((left, right) => left[0] - right[0]),
  );
};

export const queryAfterRemovingMiddle = () => queryAfterRemove(1);

export const queryAfterRemovingLeaf = () => queryAfterRemove(2);

export const queryFindsCoveringIntervals = () => !tested || found === wanted;
