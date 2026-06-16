return {
    -- wich modules to load, in case you want to add your own stuff
    load = function ()
        require("user.animations")
        require("user.env")
        require("user.general")
        require("user.input")
        require("user.monitors")
        require("user.keybindings")
        require("user.windowrules")
        require("user.workspaces")
        require("user.autostart")
    end
}