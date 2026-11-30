function Linemode:eza()
    local c = self._file.cha
    local size = c.is_dir and "-" or ya.readable_size(c.len)
    local user = ya.user_name and ya.user_name(c.uid) or tostring(c.uid)
    local t = math.floor(c.mtime or 0)
    local fmt = os.date("%Y", t) == os.date("%Y") and "%e %b %H:%M" or "%e %b  %Y"
    return string.format("%s %5s %s %s", c:perm() or "", size, user, os.date(fmt, t))
end
