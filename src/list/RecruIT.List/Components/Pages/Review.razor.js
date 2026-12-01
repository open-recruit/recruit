// The review queue's gestures (see Review.razor): dragging the current card left or right past a
// threshold decides on the patient, the arrow keys do the same from the keyboard, and flyOut
// animates the card off screen once a decision is being saved. Blazor owns the markup; this only
// moves the card with inline styles and reports back what the reviewer did.

const reducedMotion = () => window.matchMedia("(prefers-reduced-motion: reduce)").matches;

/** Fraction of the card's width it has to be dragged to count as a decision (capped in px). */
const thresholdFor = (card) => Math.min(140, card.offsetWidth * 0.3);

const currentCard = (root) => root.querySelector(".review-card-current");

/** Keystrokes typed into a field, or meant for an open sheet or menu, aren't review shortcuts. */
function isForSomethingElse(event) {
  const target = event.target;
  if (target instanceof HTMLElement && target.closest("input, textarea, select, [contenteditable='true'], [role='dialog']")) {
    return true;
  }
  return document.querySelector("[role='dialog'][data-state='open'], [role='menu']") !== null;
}

function shortcutFor(event) {
  if ((event.ctrlKey || event.metaKey) && !event.altKey && !event.shiftKey && event.key.toLowerCase() === "z") {
    return "undo";
  }
  if (event.ctrlKey || event.metaKey || event.altKey || event.shiftKey) {
    return null;
  }
  switch (event.key) {
    case "ArrowRight":
      return "eligible";
    case "ArrowLeft":
      return "ineligible";
    case "ArrowDown":
      return "skip";
    default:
      return null;
  }
}

function setDrag(card, dx) {
  const threshold = thresholdFor(card);
  card.style.transform = `translateX(${dx}px) rotate(${dx / 24}deg)`;
  // -1 (fully towards ineligible) .. 1 (fully towards eligible), drives the overlays in app.css.
  card.style.setProperty("--swipe", Math.max(-1, Math.min(1, dx / threshold)).toFixed(3));
}

function clearDrag(card) {
  card.style.transition = "";
  card.style.transform = "";
  card.style.removeProperty("--swipe");
  card.classList.remove("review-card-dragging");
}

export function init(root, dotnet) {
  let drag = null;

  const onKeyDown = (event) => {
    if (event.repeat || isForSomethingElse(event)) {
      return;
    }
    const shortcut = shortcutFor(event);
    if (shortcut === null) {
      return;
    }
    event.preventDefault();
    dotnet.invokeMethodAsync("OnGesture", shortcut);
  };

  const onPointerDown = (event) => {
    const card = currentCard(root);
    if (!card || !card.contains(event.target) || event.button !== 0 || !event.isPrimary) {
      return;
    }
    // Buttons, links and text selection inside the card keep working as usual.
    if (event.target instanceof HTMLElement && event.target.closest("button, a, input, textarea, [data-no-swipe]")) {
      return;
    }
    drag = { card, pointerId: event.pointerId, startX: event.clientX, dx: 0, moved: false };
  };

  const onPointerMove = (event) => {
    if (!drag || event.pointerId !== drag.pointerId) {
      return;
    }
    drag.dx = event.clientX - drag.startX;
    if (!drag.moved && Math.abs(drag.dx) < 6) {
      return;
    }
    if (!drag.moved) {
      drag.moved = true;
      drag.card.setPointerCapture(drag.pointerId);
      drag.card.classList.add("review-card-dragging");
      window.getSelection()?.removeAllRanges();
    }
    setDrag(drag.card, drag.dx);
  };

  const onPointerUp = (event) => {
    if (!drag || event.pointerId !== drag.pointerId) {
      return;
    }
    const { card, dx, moved } = drag;
    drag = null;
    if (!moved) {
      return;
    }
    card.classList.remove("review-card-dragging");
    if (event.type === "pointerup" && Math.abs(dx) >= thresholdFor(card)) {
      // Leave the card where it was dropped - flyOut takes it from there once .NET has the decision.
      dotnet.invokeMethodAsync("OnGesture", dx > 0 ? "eligible" : "ineligible");
      return;
    }
    snapBack(card);
  };

  document.addEventListener("keydown", onKeyDown);
  root.addEventListener("pointerdown", onPointerDown);
  root.addEventListener("pointermove", onPointerMove);
  root.addEventListener("pointerup", onPointerUp);
  root.addEventListener("pointercancel", onPointerUp);
  // Lets the end-to-end tests wait until the shortcuts are live rather than retrying keypresses.
  root.dataset.gesturesReady = "true";

  return {
    dispose() {
      document.removeEventListener("keydown", onKeyDown);
      root.removeEventListener("pointerdown", onPointerDown);
      root.removeEventListener("pointermove", onPointerMove);
      root.removeEventListener("pointerup", onPointerUp);
      root.removeEventListener("pointercancel", onPointerUp);
    },
  };
}

function snapBack(card) {
  if (reducedMotion()) {
    clearDrag(card);
    return;
  }
  card.style.transition = "transform 180ms ease-out";
  card.style.transform = "";
  card.style.setProperty("--swipe", "0");
  card.addEventListener("transitionend", () => clearDrag(card), { once: true });
}

/**
 * Animates the current card off screen - right for eligible, left for ineligible, up for a skip -
 * and resolves once it's gone (straight away with reduced motion).
 */
export function flyOut(root, direction) {
  const card = currentCard(root);
  if (!card || reducedMotion()) {
    return Promise.resolve();
  }
  const x = direction === "eligible" ? 1 : direction === "ineligible" ? -1 : 0;
  card.style.transition = "transform 220ms ease-in, opacity 220ms ease-in";
  card.style.setProperty("--swipe", String(x));
  card.style.transform = x === 0 ? "translateY(-2.5rem) scale(0.96)" : `translateX(${x * 120}vw) rotate(${x * 18}deg)`;
  card.style.opacity = "0";
  return new Promise((resolve) => {
    const done = () => resolve();
    card.addEventListener("transitionend", done, { once: true });
    setTimeout(done, 300);
  });
}

/** Puts the current card back in place - after a decision that failed to save. */
export function reset(root) {
  const card = currentCard(root);
  if (card) {
    card.style.opacity = "";
    snapBack(card);
  }
}
