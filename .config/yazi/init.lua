-- Adds file size as its own linemode child, rendered before the "solo"
-- child (order 1000 in yazi-plugin's preset/components/linemode.lua) that
-- renders mgr.linemode ("mtime" in yazi.toml). Native linemode only
-- supports one metadata field at a time, so this is the only way to show
-- size and mtime together per row.
--
-- Directories are skipped rather than falling back to the built-in
-- Linemode:size()'s item-count behavior, which only resolves once a
-- directory has been hovered (its contents get lazily loaded into history)
-- — that made counts appear/disappear depending on visit history.
Linemode:children_add(function(self)
	if self._file.cha.is_dir then
		return ""
	end
	local size = self._file:size()
	return size and (" " .. ya.readable_size(size)) or ""
end, 900)
