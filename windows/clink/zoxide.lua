-- z and zi for cmd: jump to folders you use often. Needs zoxide (and fzf for zi).
--   z          home folder
--   z -        previous folder
--   z dot      best match for "dot"
--   zi dot     pick from a list

local current, previous

local function quoted(dir)
    -- A trailing backslash would escape the closing quote (C:\ becomes C:\.)
    if dir:sub(-1) == '\\' then dir = dir .. '.' end
    return '"' .. dir .. '"'
end

-- Runs before every prompt: when the folder changed, tell zoxide.
clink.onbeginedit(function()
    local cwd = os.getcwd()
    if cwd == current then return end
    if current then
        previous = current
        os.execute('zoxide add -- ' .. quoted(cwd) .. ' 2>nul')
    end
    current = cwd
end)

local function query(args)
    local pipe = io.popen('zoxide query ' .. args)
    local dir = pipe and pipe:read('*line')
    if pipe then pipe:close() end
    if dir and dir ~= '' then return ' cd /d ' .. quoted(dir) end
    return ' echo No matching folder yet. Visit it once with cd or y first.'
end

clink.onfilterinput(function(line)
    local cmd, rest = line:match('^%s*(zi?)%s*$'), ''
    if not cmd then cmd, rest = line:match('^%s*(zi?)%s+(.-)%s*$') end
    if not cmd then return end

    if cmd == 'zi' then
        return query('--interactive -- ' .. rest), false
    elseif rest == '' then
        return ' cd /d "%USERPROFILE%"', false
    elseif rest == '-' then
        return previous and (' cd /d ' .. quoted(previous)) or ' echo No previous folder yet.', false
    end

    local path = rest:gsub('"', '')
    if os.isdir(path) then return ' cd /d ' .. quoted(path), false end
    return query('--exclude ' .. quoted(os.getcwd()) .. ' -- ' .. rest), false
end)

-- Color z and zi like the other aliases, instead of red for "unknown command".
local colors = clink.classifier(1)
function colors:classify(commands)
    for _, command in ipairs(commands) do
        local word = command.line_state:getword(command.line_state:getcommandwordindex())
        if word == 'z' or word == 'zi' then
            command.classifications:classifyword(command.line_state:getcommandwordindex(), 'd')
        end
    end
end
