import { fireEvent, render, screen, within } from "@testing-library/react";
import { expect, test } from "vitest";
import Home from "@/app/page";
import Support from "@/app/support/page";
import Privacy from "@/app/privacy/page";
import Terms from "@/app/terms/page";

test.each([
  ["Support", "/support", Support],
  ["Privacy policy", "/privacy", Privacy],
  ["Terms of service", "/terms", Terms],
] as const)("the landing page links to %s", (name, path, Page) => {
  const { rerender } = render(<Home />);
  const footer = within(screen.getByRole("contentinfo"));
  expect(footer.getByRole("link", { name })).toHaveAttribute("href", path);
  rerender(<Page />);
  expect(screen.getByRole("heading", { level: 1, name })).toBeVisible();
  for (const link of screen.getAllByRole("link", { name: "nebulaGEDsupport@gmail.com" })) {
    expect(link).toHaveAttribute("href", "mailto:nebulaGEDsupport@gmail.com");
  }
});

test("visitors can check answers and change subjects without carrying over a result", () => {
  render(<Home />);
  const check = () => screen.getByRole("button", { name: "Check answer" });
  expect(check()).toBeDisabled();
  fireEvent.click(screen.getByLabelText("$24"));
  fireEvent.click(check());
  expect(screen.getByText("The answer is $30.")).toBeVisible();
  fireEvent.click(screen.getByRole("button", { name: "Next subject" }));
  expect(screen.getByRole("button", { name: "Language Arts" })).toHaveAttribute("aria-pressed", "true");
  expect(check()).toBeDisabled();
  fireEvent.click(screen.getByRole("button", { name: "Science" }));
  fireEvent.click(screen.getByLabelText("Hours of light"));
  fireEvent.click(check());
  expect(screen.getByText("Correct.")).toBeVisible();
});

test("the planner keeps each subject independent and checks the passing boundary", () => {
  render(<Home />);
  const math = screen.getByRole("slider", { name: "Math" });
  const social = screen.getByRole("slider", { name: "Social Studies" });
  expect(screen.getByText(/Start with Math/)).toBeVisible();
  fireEvent.change(math, { target: { value: "200" } });
  expect(social).toHaveValue("142");
  expect(screen.getByText(/Start with Social Studies/)).toBeVisible();
  fireEvent.change(social, { target: { value: "145" } });
  expect(screen.getByText("4 of 4 at 145 or above")).toBeVisible();
  fireEvent.click(screen.getByText("Reset example"));
  expect(math).toHaveValue("138");
});

test("wrong answers offer specific feedback, a retry and guided practice", () => {
  render(<Home />);
  fireEvent.click(screen.getByLabelText("$24"));
  fireEvent.click(screen.getByRole("button", { name: "Check answer" }));
  expect(screen.getByText(/80 flyers/)).toBeVisible();
  expect(screen.getByText(/Study unit rates/)).toHaveAttribute("href", "#lesson");
  fireEvent.click(screen.getByText("Retry question"));
  expect(screen.getByLabelText("$24")).not.toBeChecked();
  fireEvent.click(screen.getByLabelText("$0.67"));
  expect(screen.getByText(/You divided rides/)).toBeVisible();
  fireEvent.click(screen.getByLabelText("$1.50"));
  expect(screen.getByText(/Multiply by 8/)).toBeVisible();
});

test("a subject cover opens the corresponding practice question", () => {
  render(<Home />);
  const book = screen.getByRole("link", { name: /Practice Social Studies/ });
  expect(book).toHaveAttribute("href", "#practice");
  fireEvent.click(book);
  expect(screen.getByRole("radio", { name: "A diary entry by an attendee" })).toBeVisible();
});

test("the worked example draws the rise and run, then restarts", () => {
  render(<Home />);
  const review = within(screen.getByRole("region", { name: "Why is the slope 2?" }));
  const previous = review.getByRole("button", { name: "Previous step" });
  expect(previous).toBeDisabled();
  for (const formula of ["8 − 4 = 4", "4 − 2 = 2", "4 ÷ 2 = 2"]) {
    fireEvent.click(review.getByRole("button", { name: "Next step" }));
    expect(review.getByText(formula)).toBeVisible();
  }
  fireEvent.click(review.getByRole("button", { name: "Start again" }));
  expect(previous).toBeDisabled();
});
