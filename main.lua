if os.getenv("LOCAL_LUA_DEBUGGER_VSCODE") == "1" then
    require("lldebugger").start()
end

function love.load()
    winWidth = 500
    winHeight = 500

    rows = 100
    cols = 100

    grid= {}

    -- for initializing a grid
    for y=1, rows do
        grid[y] = {}
        for x=1, cols do
            grid[y][x] = 0
        end
    end

    -- array, represents the position of each block that makes up the snake
    snake = {
        {x = 20, y = 20},
        {x = 21, y = 20},
        {x = 22, y = 20},
        {x = 23, y = 20},
    }

    timer = 0
    Direction = ''
end

function love.update(dt)

    -- sets direction based on the key pressed
    function love.keypressed(key)
        if key == "right" then
            Direction = 'right'
        end

        if key == "left" then
            Direction = 'left'
        end

        if key == "up" then
            Direction = 'up'
        end

        if key == "down" then
            Direction = 'down'
        end

        print(Direction)
    end

    -- snake moves every 0.15 seconds.
    timer = timer + dt
    if timer >= 0.15 then
        timer = 0

        local nextYposition = snake[1].y
        local nextXposition = snake[1].x

        if Direction == "left" then
            nextXposition = nextXposition - 1
        end

        if Direction == "right" then
            nextXposition = nextXposition + 1
        end

        if Direction == "up" then
            nextYposition = nextYposition - 1
        end

        if Direction == "down" then
            nextYposition = nextYposition + 1
        end

       table.insert(snake, 1, {x = nextXposition, y = nextYposition})
       table.remove(snake)
    end

    -- resets
    if love.keyboard.isDown("space") then
        love.load()
    end

end

function love.draw()
    pixelSize = 20          -- size of 1 block
    gap = pixelSize - 1     -- gap between each block

    function drawplease(x, y, mode)
        love.graphics.rectangle(mode, (x-1)*pixelSize, (y-1)*pixelSize, gap, gap)
    end

    -- drawing grid
    for y= 1, rows do
        for x=1, cols do
            love.graphics.setColor(0.2,0.2,0.2) -- grey
            drawplease(x, y, "line")
        end
    end

    -- for drawing snake
    for i, segment in ipairs(snake) do
        love.graphics.setColor(0,1,0)  -- green
        drawplease(segment.x, segment.y, "fill")
    end

    -- apple
    love.graphics.setColor(1,0,0)   -- red
    drawplease(10, 10, "fill")
end

function checkCollision(a, b)
    local a_left = a.x
    local a_right = a.x + a.width
    local a_top = a.y
    local a_bottom = a.y + a.height

    local b_left = b.x
    local b_right = b.x + b.width
    local b_bottom = b.y + b.height
    local b_top = b.y 

    return  a_right > b_left
        and a_left < b_right
        and a_bottom > b_top
        and a_top < b_bottom
end