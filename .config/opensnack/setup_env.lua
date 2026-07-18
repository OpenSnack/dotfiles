local pkg_cmd = io.popen("luarocks path", "r")
if pkg_cmd then
    local output = pkg_cmd:read('l')
    pkg_cmd:close()
    local lua_path = string.gsub(string.gsub(output, "export LUA_PATH=", ""), "'", "");
    package.path = package.path .. ";" ..  lua_path .. ";" .. os.getenv("XDG_RUNTIME_DIR") .. "/.config/opensnack/?.lua"
end
