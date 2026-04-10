import { expect, test, vi } from "vitest";
import { hello } from "@pryon/{{ cookiecutter.slug }}/index.js";

test("hello logs greeting with defaults", () => {
  const spy = vi.spyOn(console, "log").mockImplementation(() => {});
  hello();
  expect(spy).toHaveBeenCalledWith("Hello, World! Sincerely, localhost");
  spy.mockRestore();
});
