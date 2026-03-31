local Config = require("config")

-- 加载事件处理（状态栏、标签栏样式）
require("events.right-status").setup()
require("events.tab-title").setup()
require("events.new-tab-button").setup()

return Config:init()
  :append(require("config.appearance"))
  :append(require("config.bindings"))
  :append(require("config.fonts"))
  :append(require("config.shell")).options
