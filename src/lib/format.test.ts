import { describe, expect, it } from "vitest";
import { normalizeImageUrl } from "./format";
describe("YouTube thumbnails", () => {
  it("replaces expiring Studio cover addresses with the same video's public thumbnail", () => {
    expect(normalizeImageUrl("https://i9.ytimg.com/vi_webp/EAY9UWd6Cg0/mqdefault.webp?v=6a7ce5b3&sqp=old&rs=expired")).toBe("https://img.youtube.com/vi/EAY9UWd6Cg0/hqdefault.jpg");
  });
  it("repairs episode thumbnails too", () => {
    expect(normalizeImageUrl("https://i9.ytimg.com/vi/CHaIC7V5DIY/mqdefault.jpg?v=old&rs=expired")).toBe("https://img.youtube.com/vi/CHaIC7V5DIY/hqdefault.jpg");
  });
  it("preserves other image URLs", () => {
    expect(normalizeImageUrl("https://example.org/poster.jpg")).toBe("https://example.org/poster.jpg");
  });
});