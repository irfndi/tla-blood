import {} from "node:path";

const HostDate = Date;
class FixedDate extends HostDate {
  constructor(...values: [number?]) {
    super(values.length === 0 ? 0 : values[0]);
  }
}
Object.defineProperty(globalThis, "Date", { value: FixedDate, configurable: true, writable: true });

const { default: IPCIDR } = await import("./module.js");

let tested = false;
let slice = "";

export const checkAddressSlice = () => {
  tested = true;
  slice = new IPCIDR("1.2.3.4/29").toArray({ from: "1.2.3.5", to: "1.2.3.7" }).join(",");
};

export const checkOffsetSlice = () => {
  tested = true;
  slice = new IPCIDR("1.2.3.4/29").toArray({ from: 5, to: 7 }).join(",");
};

export const slicesFromGivenAddress = () => !tested || slice === "1.2.3.5,1.2.3.6";
