local user = require("user.bootstrap")

return {
    load = function ()
        require("defaults.env")
        require("defaults.autostart")
        require("defaults.input")
        require("defaults.windowrules")
        user.load()
    end
}