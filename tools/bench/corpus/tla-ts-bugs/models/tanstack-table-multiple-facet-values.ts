import { constructTable, columnFacetingFeature, createFacetedMinMaxValues } from "./module.js";
import { storeReactivityBindings } from "@tanstack/table-core/store-reactivity-bindings";

let result = "";
let expected = "";

const measure = (sizes) => {
  if (result !== "") return;
  const table = constructTable({
    features: {
      coreReactivityFeature: storeReactivityBindings(),
      columnFacetingFeature,
      facetedMinMaxValues: createFacetedMinMaxValues()
    },
    columns: [{ accessorKey: "sizes", getUniqueValues: row => row.sizes }],
    data: sizes.map(values => ({ sizes: values }))
  });
  result = String(table.getColumn("sizes").getFacetedMinMaxValues());
  expected = "6,10";
};

export const severalSizes = () => measure([[6, 10], [8]]);
export const oneEach = () => measure([[6], [8], [10]]);
export const coversSizes = () => result === expected;
