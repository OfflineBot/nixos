for name, on in pairs(require("plugins.plugin")) do
    require("plugins." .. name).setup(on == true)
end
