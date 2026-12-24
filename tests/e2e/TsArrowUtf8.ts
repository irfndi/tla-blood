let count = 0;
const label = "naïve — ✓";

export const bump = (): void => {
  if (count >= 1) return;
  count = count + 1;
};

export const small = (): boolean => count < 2;
