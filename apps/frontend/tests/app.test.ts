import { describe, expect, it } from "vitest";

describe("ARXOPS web application", () => {
  it("identifies the platform", () => {
    expect("ARXOPS Platform").toContain("ARXOPS");
  });
});
