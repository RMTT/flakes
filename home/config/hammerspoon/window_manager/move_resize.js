const events = hs.eventtap.eventTypes;
const TRACKED_MODIFIERS = ["cmd", "ctrl", "alt", "shift"];

// Match modifier keys safely while ignoring hardware flags (e.g., fn, capslock, left/right side names)
function matchModifiers(currentFlags, expectedMods) {
  const expectedSet = new Set(expectedMods);
  const currentSet = new Set(currentFlags);

  for (const mod of TRACKED_MODIFIERS) {
    if (expectedSet.has(mod) !== currentSet.has(mod)) {
      return false;
    }
  }
  return true;
}

class EasyMoveResize {
  constructor(options = {}) {
    this.moveModifiers = options.moveModifiers || ["cmd", "ctrl"];
    this.resizeModifiers = options.resizeModifiers || ["cmd", "ctrl"];
    this.bringToFront = options.bringToFront !== false;
    this.minSize = options.minSize || { w: 150, h: 100 };
    this.disabledApps = new Set(options.disabledApps || []);

    this._state = null;
    hs.window.animationDuration = 0;

    this._initWatchers();
  }

  _initWatchers() {
    // Watch mouse down events to initiate drag
    this._downWatcher = hs.eventtap.addWatcher(
      [events.leftMouseDown, events.rightMouseDown],
      (e) => this._handleMouseDown(e),
      false
    );

    // Watch drag and movement events while dragging is active
    this._dragWatcher = hs.eventtap.addWatcher(
      [events.leftMouseDragged, events.rightMouseDragged, events.mouseMoved],
      (e) => this._handleDrag(e),
      false
    );

    // Watch mouse up events to finalize drag
    this._upWatcher = hs.eventtap.addWatcher(
      [events.leftMouseUp, events.rightMouseUp],
      (e) => this._handleMouseUp(e),
      false
    );
  }

  start() {
    if (!hs.permissions.checkAccessibility()) {
      hs.ui.alert("Hammerspoon 2 requires Accessibility permissions!").show();
      hs.permissions.requestAccessibility();
      return this;
    }

    if (this._downWatcher) this._downWatcher.start();
    return this;
  }

  stop() {
    this._cancelDrag();
    if (this._downWatcher) this._downWatcher.stop();
    return this;
  }

  // Find the topmost standard window under the cursor
  _getTargetWindow(mousePos = hs.mouse.absolutePosition()) {
    const pos = new HSPoint(mousePos.x, mousePos.y);
    for (const w of hs.window.orderedWindows()) {
      if (w.isStandard && w.isVisible && !w.isMinimized) {
        const f = w.frame;
        if (f && pos.inside(f)) {
          return w;
        }
      }
    }
    return null;
  }

  // Determine resize direction (-1: left/top, 1: right/bottom, 0: center) using a 3x3 grid
  _getResizeDirection(mousePos, frame) {
    const rx = (mousePos.x - frame.x) / frame.w;
    const ry = (mousePos.y - frame.y) / frame.h;

    let dx = rx < 0.33 ? -1 : rx > 0.66 ? 1 : 0;
    let dy = ry < 0.33 ? -1 : ry > 0.66 ? 1 : 0;

    if (dx === 0 && dy === 0) {
      dx = rx >= 0.5 ? 1 : -1;
      dy = ry >= 0.5 ? 1 : -1;
    }
    return { dx, dy };
  }

  _handleMouseDown(event) {
    const flags = event.flags;
    const isMove =
      matchModifiers(flags, this.moveModifiers) &&
      event.code === events.leftMouseDown;
    const isResize =
      matchModifiers(flags, this.resizeModifiers) &&
      event.code === events.rightMouseDown;

    if (!isMove && !isResize) return hs.eventtap.emit;

    const mousePos = event.location;
    const win = this._getTargetWindow(mousePos);
    if (!win) return hs.eventtap.emit;

    const app = win.application;
    if (app && app.name && this.disabledApps.has(app.name)) {
      return hs.eventtap.emit;
    }

    if (this.bringToFront) win.focus();

    const frame = win.frame;
    if (!frame) return hs.eventtap.emit;

    const { dx: dirX, dy: dirY } = this._getResizeDirection(mousePos, frame);

    this._state = {
      mode: isMove ? "move" : "resize",
      win,
      dirX,
      dirY,
      lastPos: { x: mousePos.x, y: mousePos.y },
    };

    this._dragWatcher.start();
    this._upWatcher.start();
    return hs.eventtap.consume; // Swallow event to prevent text selection or context menus
  }

  _handleDrag(event) {
    if (!this._state || !this._state.win) return hs.eventtap.emit;

    // Compute integer pixel delta while preserving sub-pixel remainder in lastPos
    const loc = event.location;
    const dx = Math.trunc(loc.x - this._state.lastPos.x);
    const dy = Math.trunc(loc.y - this._state.lastPos.y);

    if (dx === 0 && dy === 0) return hs.eventtap.consume;

    this._state.lastPos.x += dx;
    this._state.lastPos.y += dy;

    const win = this._state.win;

    if (this._state.mode === "move") {
      const pos = win.position;
      if (pos) {
        win.position = new HSPoint(pos.x + dx, pos.y + dy);
      }
    } else if (this._state.mode === "resize") {
      const f = win.frame;
      if (!f) return hs.eventtap.consume;

      let newX = f.x;
      let newY = f.y;
      let newW = f.w;
      let newH = f.h;

      // Adjust width and horizontal position
      if (this._state.dirX === 1) {
        newW = Math.max(this.minSize.w, f.w + dx);
      } else if (this._state.dirX === -1) {
        newW = Math.max(this.minSize.w, f.w - dx);
        newX = f.x + (f.w - newW);
      }

      // Adjust height and vertical position
      if (this._state.dirY === 1) {
        newH = Math.max(this.minSize.h, f.h + dy);
      } else if (this._state.dirY === -1) {
        newH = Math.max(this.minSize.h, f.h - dy);
        newY = f.y + (f.h - newH);
      }

      win.moveAndResize(new HSRect(newX, newY, newW, newH), 0);
    }

    return hs.eventtap.consume;
  }

  _handleMouseUp(_event) {
    if (this._state) {
      this._cancelDrag();
      return hs.eventtap.consume;
    }
    return hs.eventtap.emit;
  }

  _cancelDrag() {
    this._state = null;
    if (this._dragWatcher) this._dragWatcher.stop();
    if (this._upWatcher) this._upWatcher.stop();
  }
}

module.exports = EasyMoveResize;
