import { toCurrency } from "./package/src/pt-BR.js";

let tested = false;
let wanted = "";
let words = "";

export const spellTwoPounds = () => {
  tested = true;
  wanted = "duas libras";
  words = toCurrency(2, { currency: "GBP" });
};

export const spellTwoReais = () => {
  tested = true;
  wanted = "dois reais";
  words = toCurrency(2, { currency: "BRL" });
};

export const numeralAgreesWithCurrencyNoun = () => !tested || words === wanted;
