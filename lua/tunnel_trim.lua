local path = arg[1]
assert(path, "file path required")
local f = assert(io.open(path, "r"))
local out, trimmed = {}, 0
for line in f:lines() do
  local clean, n = line:gsub("%s+$", "")
  trimmed = trimmed + n
  out[#out + 1] = clean
end
f:close()
local w = assert(io.open(path, "w"))
w:write(table.concat(out, "\n") .. "\n")
w:close()
print(string.format("file=%s trimmed=%d", path, trimmed))