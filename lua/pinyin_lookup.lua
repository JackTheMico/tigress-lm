local M = {}
local loaded = false
local by_first = {}
local code_of = {}

local function split_chars(text)
    local chars = {}
    for ch in text:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
        chars[#chars + 1] = ch
    end
    return chars
end

local function tiger_code(text)
    local chars = split_chars(text)
    if #chars == 1 then
        return code_of[text]
    end
    local codes = {}
    for i = 1, #chars do
        local code = code_of[chars[i]]
        if not code then return nil end
        codes[i] = code
    end
    return table.concat(codes, " ")
end

local function load()
    if loaded then return end
    loaded = true
    local src = debug.getinfo(1, "S").source
    if src:sub(1, 1) == "@" then src = src:sub(2) end
    local dir = src:match("^(.*)[/\\][^/\\]*$") or "."
    local file = io.open(dir .. "/../pinyin_lookup.tsv", "r")
    if not file then return end
    for line in file:lines() do
        local code, weight, word = line:match("^([a-z]+)\t(%d+)\t(.+)$")
        if code then
            local first = code:sub(1, 1)
            local list = by_first[first]
            if not list then
                list = {}
                by_first[first] = list
            end
            list[#list + 1] = { code = code, weight = tonumber(weight) or 0, text = word }
        end
    end
    file:close()
    local codes = io.open(dir .. "/../tiger_sentence.codes.txt", "r")
    if codes then
        for line in codes:lines() do
            local word, code = line:match("^([^\t#]+)\t([a-z]+)$")
            if word and not code_of[word] then
                code_of[word] = code
            end
        end
        codes:close()
    end
end

function M.translator(input, seg, env)
    if input:sub(1, 1) ~= "`" then return end
    local query = input:sub(2)
    if query == "" or query:find("[^a-z]") then return end
    load()
    local list = by_first[query:sub(1, 1)]
    if not list then return end
    local count = 0
    for i = 1, #list do
        local item = list[i]
        if item.code:sub(1, #query) == query then
            yield(Candidate("pinyin_lookup", seg.start, seg._end, item.text,
                tiger_code(item.text) or item.code))
            count = count + 1
            if count >= 12 then break end
        end
    end
end

return M
