require("./basic");

const EasyMoveResize = require("./move_resize");

const easyWindow = new EasyMoveResize({
  moveModifiers: ["cmd", "ctrl"],
  resizeModifiers: ["cmd", "ctrl"],
  bringToFront: true,
  disabledApps: [],
}).start();

module.exports = { easyWindow };
