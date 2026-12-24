import { OrderedIterable, Direction } from "./module.js";

let result = "";
let expected = "";

export const latestFirst = () => {
  const orders = new OrderedIterable([{ id: 7 }, { id: 3 }], [
    { sortLevel: 0, selector: (row, index) => index, direction: Direction.Descending }
  ]);
  result = Array.from(orders).map(row => row.id).join(",");
  expected = "3,7";
};

export const byNumber = () => {
  const orders = new OrderedIterable([{ id: 7 }, { id: 3 }], [
    { sortLevel: 0, selector: row => row.id, direction: Direction.Ascending }
  ]);
  result = Array.from(orders).map(row => row.id).join(",");
  expected = "3,7";
};

export const inOrder = () => result === expected;
