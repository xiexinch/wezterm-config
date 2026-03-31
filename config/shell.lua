local wezterm = require('wezterm')

-- 检测平台
local is_windows = wezterm.target_triple:find("windows") ~= nil
local is_mac = wezterm.target_triple:find("darwin") ~= nil

-- 默认程序配置
local default_prog = {}
local launch_menu = {}

if is_windows then
    -- ==================== Windows 配置 ====================
    -- 默认使用 PowerShell 7 (如果安装了的话)
    -- 如果没有安装 PowerShell 7，会自动回退到 Windows PowerShell
    
    -- 默认使用 PowerShell 7
    -- -NoLogo: 不显示版权信息
    -- -NoExit: 执行命令后不退出（用于启动菜单）
    default_prog = { "pwsh.exe", "-NoLogo" }
    
    -- 启动菜单选项
    launch_menu = {
        {
            label = "PowerShell 7",
            args = { "pwsh.exe", "-NoLogo" },
        },
        {
            label = "Windows PowerShell",
            args = { "powershell.exe", "-NoLogo" },
        },
        {
            label = "Command Prompt",
            args = { "cmd.exe" },
        },
        {
            label = "Git Bash",
            args = { "C:\\Program Files\\Git\\bin\\bash.exe", "-li" },
        },
        -- WSL（如果安装了的话）
        {
            label = "WSL - Ubuntu",
            args = { "wsl.exe", "-d", "Ubuntu" },
        },
    }
    
elseif is_mac then
    -- ==================== macOS 配置 ====================
    default_prog = { "/opt/homebrew/bin/fish", "-l" }
    
    launch_menu = {
        {
            label = "Fish",
            args = { "/opt/homebrew/bin/fish", "-l" },
        },
        {
            label = "Zsh",
            args = { "/bin/zsh", "-l" },
        },
        {
            label = "Bash",
            args = { "/bin/bash", "-l" },
        },
    }
    
else
    -- ==================== Linux 配置 ====================
    default_prog = { "/usr/bin/fish", "-l" }
    
    launch_menu = {
        {
            label = "Fish",
            args = { "/usr/bin/fish", "-l" },
        },
        {
            label = "Zsh",
            args = { "/usr/bin/zsh", "-l" },
        },
        {
            label = "Bash",
            args = { "/bin/bash", "-l" },
        },
    }
end

return {
    -- 默认启动的程序
    default_prog = default_prog,
    
    -- 启动菜单（按 Alt+L 显示）
    launch_menu = launch_menu,
    
    -- 禁用默认的启动菜单，使用我们自己的
    -- disable_default_launch_menu = true,
}
