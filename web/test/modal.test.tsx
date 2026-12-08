import { fireEvent, render, screen } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import { ConfirmDialog, Modal } from "@/components/Modal";
import { I18nProvider } from "@/lib/i18n";

function renderWithI18n(ui: React.ReactNode) {
  return render(<I18nProvider>{ui}</I18nProvider>);
}

describe("Modal", () => {
  it("renders as an accessible dialog and closes on Escape", () => {
    const onClose = vi.fn();
    renderWithI18n(
      <Modal title="Edit thing" onClose={onClose}>
        <p>body</p>
      </Modal>,
    );
    const dialog = screen.getByRole("dialog");
    expect(dialog).toHaveAttribute("aria-modal", "true");
    expect(screen.getByText("Edit thing")).toBeInTheDocument();

    const cancel = new Event("cancel", { cancelable: true });
    expect(fireEvent(dialog, cancel)).toBe(false);
    expect(onClose).toHaveBeenCalledTimes(1);
  });

  it("closes on backdrop click but not on panel click", () => {
    const onClose = vi.fn();
    renderWithI18n(
      <Modal title="T" onClose={onClose}>
        <p>inside</p>
      </Modal>,
    );
    fireEvent.mouseDown(screen.getByText("inside"));
    expect(onClose).not.toHaveBeenCalled();

    const backdrop = screen.getByRole("dialog");
    fireEvent.mouseDown(backdrop);
    expect(onClose).toHaveBeenCalledTimes(1);
  });

  it("keeps field focus when the close handler changes", () => {
    const { rerender } = renderWithI18n(
      <Modal title="T" onClose={() => {}}>
        <input aria-label="Text" />
      </Modal>,
    );
    const input = screen.getByRole("textbox", { name: "Text" });
    input.focus();
    rerender(
      <I18nProvider>
        <Modal title="T" onClose={() => {}}>
          <input aria-label="Text" />
        </Modal>
      </I18nProvider>,
    );
    expect(input).toHaveFocus();
  });
});

describe("ConfirmDialog", () => {
  it("renders nothing when closed", () => {
    const { container } = renderWithI18n(
      <ConfirmDialog
        open={false}
        title="Delete?"
        message="sure?"
        confirmLabel="Delete"
        onConfirm={() => {}}
        onCancel={() => {}}
      />,
    );
    expect(container.querySelector('[role="dialog"]')).toBeNull();
  });

  it("confirm button triggers onConfirm", () => {
    const onConfirm = vi.fn();
    renderWithI18n(
      <ConfirmDialog
        open
        title="Delete unit"
        message="Delete Unit 3?"
        confirmLabel="Delete"
        danger
        onConfirm={onConfirm}
        onCancel={() => {}}
      />,
    );
    fireEvent.click(screen.getByRole("button", { name: "Delete" }));
    expect(onConfirm).toHaveBeenCalledTimes(1);
  });
});
