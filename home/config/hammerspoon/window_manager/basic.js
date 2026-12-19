const savedFrames = new Map();

hs.hotkey.bind(["cmd"], "m", () => {
  const win = hs.window.focusedWindow();
  if (!win || !win.isStandard) return;

  const id = win.id;
  const curFrame = win.frame;
  const screen = win.screen;
  if (!curFrame || !screen) return;

  const maxFrame = screen.frame;

  if (savedFrames.has(id) && curFrame.equals(maxFrame)) {
    win.frame = savedFrames.get(id);
    savedFrames.delete(id);
  } else {
    savedFrames.set(id, curFrame);
    win.frame = maxFrame;
  }
});
