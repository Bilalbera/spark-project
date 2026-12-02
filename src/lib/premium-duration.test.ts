import { describe, expect, it } from "vitest";
import { parsePremiumDays } from "./premium-duration";
describe("founder Premium duration", () => {
  it("accepts 30 days", () => { expect(parsePremiumDays("30")).toBe(30); });
  it("accepts 60 days", () => { expect(parsePremiumDays("60")).toBe(60); });
  it("accepts custom whole days", () => { expect(parsePremiumDays("45")).toBe(45); });
  it("rejects nonpositive and fractional days", () => {
    for (const value of ["0", "-30", "1.5", "", "abc", "2147483648"]) expect(parsePremiumDays(value)).toBeNull();
  });
});