local wezterm = require("wezterm")
local act = wezterm.action

-- Leader 键配置：类似 Tmux，按 Ctrl+B 后按其他键
-- 超时时间 2 秒，超过后需要重新按 Leader
local leader = { key = "b", mods = "CTRL", timeout_milliseconds = 2000 }

-- 辅助键：Alt 作为修饰键（Windows）
local SUPER = "ALT"

local keys = {
  -- ==================== Leader + ? 快捷键（Tmux 风格）====================
  
  -- 分割面板（Tmux 风格）
  { key = "-", mods = "LEADER", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
  { key = "\\", mods = "LEADER", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
  -- 备选：| 和 _ 也作为分割键
  { key = "|", mods = "LEADER", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
  { key = "_", mods = "LEADER", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
  
  -- 切换面板（vim 风格）
  { key = "h", mods = "LEADER", action = act.ActivatePaneDirection("Left") },
  { key = "j", mods = "LEADER", action = act.ActivatePaneDirection("Down") },
  { key = "k", mods = "LEADER", action = act.ActivatePaneDirection("Up") },
  { key = "l", mods = "LEADER", action = act.ActivatePaneDirection("Right") },
  
  -- 调整面板大小
  { key = "H", mods = "LEADER", action = act.AdjustPaneSize({ "Left", 5 }) },
  { key = "J", mods = "LEADER", action = act.AdjustPaneSize({ "Down", 5 }) },
  { key = "K", mods = "LEADER", action = act.AdjustPaneSize({ "Up", 5 }) },
  { key = "L", mods = "LEADER", action = act.AdjustPaneSize({ "Right", 5 }) },
  
  -- 关闭面板
  { key = "x", mods = "LEADER", action = act.CloseCurrentPane({ confirm = false }) },
  { key = "d", mods = "LEADER", action = act.CloseCurrentPane({ confirm = false }) },
  
  -- 最大化面板
  { key = "z", mods = "LEADER", action = act.TogglePaneZoomState },
  
  -- 新建标签页
  { key = "c", mods = "LEADER", action = act.SpawnTab("CurrentPaneDomain") },
  
  -- 关闭标签页
  { key = "&", mods = "LEADER", action = act.CloseCurrentTab({ confirm = false }) },
  
  -- 切换标签页
  { key = "n", mods = "LEADER", action = act.ActivateTabRelative(1) },
  { key = "p", mods = "LEADER", action = act.ActivateTabRelative(-1) },
  { key = "1", mods = "LEADER", action = act.ActivateTab(0) },
  { key = "2", mods = "LEADER", action = act.ActivateTab(1) },
  { key = "3", mods = "LEADER", action = act.ActivateTab(2) },
  { key = "4", mods = "LEADER", action = act.ActivateTab(3) },
  { key = "5", mods = "LEADER", action = act.ActivateTab(4) },
  { key = "6", mods = "LEADER", action = act.ActivateTab(5) },
  { key = "7", mods = "LEADER", action = act.ActivateTab(6) },
  { key = "8", mods = "LEADER", action = act.ActivateTab(7) },
  { key = "9", mods = "LEADER", action = act.ActivateTab(8) },
  { key = "0", mods = "LEADER", action = act.ActivateTab(-1) },
  
  -- 重命名标签
  { key = ",", mods = "LEADER", action = act.PromptInputLine({
      description = "Enter new name for tab",
      action = wezterm.action_callback(function(window, pane, line)
        if line then
          local tab = pane:tab()
          if tab then
            tab:set_title(line)
          end
        end
      end),
    }),
  },
  
  -- 复制模式（类似 Tmux 的 [）
  { key = "[", mods = "LEADER", action = act.ActivateCopyMode },
  
  -- 粘贴（类似 Tmux 的 ]）
  { key = "]", mods = "LEADER", action = act.PasteFrom("Clipboard") },

  -- ==================== Alt + 方向键 切换面板（用户要求）====================
  { key = "LeftArrow", mods = SUPER, action = act.ActivatePaneDirection("Left") },
  { key = "DownArrow", mods = SUPER, action = act.ActivatePaneDirection("Down") },
  { key = "UpArrow", mods = SUPER, action = act.ActivatePaneDirection("Up") },
  { key = "RightArrow", mods = SUPER, action = act.ActivatePaneDirection("Right") },

  -- ==================== 其他常用快捷键 ====================
  
  -- 复制粘贴
  { key = "c", mods = "CTRL|SHIFT", action = act.CopyTo("Clipboard") },
  { key = "v", mods = "CTRL|SHIFT", action = act.PasteFrom("Clipboard") },
  
  -- 字体调整
  { key = "+", mods = SUPER, action = act.IncreaseFontSize },
  { key = "-", mods = SUPER, action = act.DecreaseFontSize },
  { key = "0", mods = SUPER, action = act.ResetFontSize },
  
  -- 全屏
  { key = "f", mods = SUPER, action = act.ToggleFullScreen },
  
  -- 搜索
  { key = "f", mods = "CTRL|SHIFT", action = act.Search({ CaseInSensitiveString = "" }) },
  
  -- 新建窗口
  { key = "n", mods = "CTRL|SHIFT", action = act.SpawnWindow },
  
  -- 重载配置
  { key = "r", mods = "CTRL|SHIFT", action = act.ReloadConfiguration },
  
  -- 显示启动器
  { key = "l", mods = SUPER, action = act.ShowLauncher },
  
  -- 功能键
  { key = "F1", mods = "NONE", action = act.ActivateCopyMode },
  { key = "F2", mods = "NONE", action = act.ActivateCommandPalette },
  { key = "F3", mods = "NONE", action = act.ShowLauncher },
  { key = "F4", mods = "NONE", action = act.ShowTabNavigator },
  { key = "F11", mods = "NONE", action = act.ToggleFullScreen },
  { key = "F12", mods = "NONE", action = act.ShowDebugOverlay },
}

local mouse_bindings = {
  -- Ctrl+点击打开链接
  {
    event = { Up = { streak = 1, button = "Left" } },
    mods = "CTRL",
    action = act.OpenLinkAtMouseCursor,
  },
  -- 左键选择文本
  {
    event = { Down = { streak = 1, button = "Left" } },
    mods = "NONE",
    action = act.SelectTextAtMouseCursor("Cell"),
  },
  -- 拖拽扩展选择
  {
    event = { Drag = { streak = 1, button = "Left" } },
    mods = "NONE",
    action = act.ExtendSelectionToMouseCursor("Cell"),
  },
  -- 三击选择整行
  {
    event = { Down = { streak = 3, button = "Left" } },
    mods = "NONE",
    action = act.SelectTextAtMouseCursor("Line"),
  },
  -- 双击选择单词
  {
    event = { Down = { streak = 2, button = "Left" } },
    mods = "NONE",
    action = act.SelectTextAtMouseCursor("Word"),
  },
  -- 滚轮滚动
  {
    event = { Down = { streak = 1, button = { WheelUp = 1 } } },
    mods = "NONE",
    action = act.ScrollByCurrentEventWheelDelta,
  },
  {
    event = { Down = { streak = 1, button = { WheelDown = 1 } } },
    mods = "NONE",
    action = act.ScrollByCurrentEventWheelDelta,
  },
}

return {
  leader = leader,
  keys = keys,
  mouse_bindings = mouse_bindings,
}
