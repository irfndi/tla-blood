import { DateRangeSelectionStrategy } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const click = (day: number) => {
  const start = new Date(2015, 0, 10);
  return DateRangeSelectionStrategy.getNextState([start, null], new Date(2015, 0, day), false).boundary;
};

export const clearDeparture = () => {
  tested = true;
  result = click(10);
  expected = "start";
};

export const completeTrip = () => {
  tested = true;
  result = click(14);
  expected = "end";
};

export const namesChangedEndpoint = () => !tested || result === expected;
