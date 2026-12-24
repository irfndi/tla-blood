import { Netmask } from "./module.js";

let tested = false;
let mask = "";
let base = "";

const build = (firstMask: number | string, secondMask: number | string) => {
  tested = true;
  try {
    mask = new Netmask("216.240.32.0", firstMask).mask;
  } catch {
    mask = "THROW";
  }
  try {
    base = new Netmask("192.168.1.134", secondMask).base;
  } catch {
    base = "THROW";
  }
};

export const checkNumericMask = () => build(0xffffff00, 0xffffffc0);

export const checkDottedMask = () => build("255.255.255.0", "255.255.255.192");

export const keepsMask = () => !tested || (mask === "255.255.255.0" && base === "192.168.1.128");