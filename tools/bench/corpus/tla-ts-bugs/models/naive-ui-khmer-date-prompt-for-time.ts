import kmKH from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const timePrompt = () => {
  tested = true;
  result = kmKH.DatePicker.selectTime.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "6023,6098,6042,6078,6047,6042,6078,6047,6040,6089,6084,6020";
};

export const datePrompt = () => {
  tested = true;
  result = kmKH.DatePicker.selectDate.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "6023,6098,6042,6078,6047,6042,6078,6047,6016,6070,6043,6036,6042,6071,6021,6098,6022,6081,6033";
};

export const promptMatchesField = () => !tested || result === expected;
