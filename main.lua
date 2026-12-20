if os.getenv("LOCAL_LUA_DEBUGGER_VSCODE") == "1" then
    require("lldebugger").start()
end

function love.load()
    -- screen width and height
    winWidth = 500
    winHeight = 500

    -- number of rows and columns on the screen
    rows = 25
    cols = 25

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

    -- apple
    apple = {
        {x = 10, y = 10}
    }

    timer = 0
    Direction = ''
    score = 0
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
    end

    -- snake moves every 0.15 seconds.
    timer = timer + dt
    if timer >= 0.15 then
        timer = 0

        local nextYposition = snake[1].y
        local nextXposition = snake[1].x

        if Direction == "left" then
            nextXposition = nextXposition - 1

            -- if snakes head goes off screen
            if nextXposition < 0 then
                nextXposition = cols
            end
        end

        if Direction == "right" then
            nextXposition = nextXposition + 1

            if nextXposition > cols then
                nextXposition = 1
            end
        end

        if Direction == "up" then
            nextYposition = nextYposition - 1

            if nextYposition < 0 then
                nextYposition = rows
            end
        end

        if Direction == "down" then
            nextYposition = nextYposition + 1

            if nextYposition > rows then
                nextYposition = 1
            end
        end

       table.insert(snake, 1, {x = nextXposition, y = nextYposition})
       table.remove(snake)

       for i, segment in ipairs(snake) do

            if --[[ i ~= #segment ]]
             nextXposition ==  segment.x
            and nextYposition == segment.y 
            then
                love.load()
            end
       end

       -- if snake's head and the apple meet, changes the coordinates of the apple
       if nextXposition == apple[1].x 
       and nextYposition == apple[1].y then
            apple[1].x = love.math.random(1, 25)
            apple[1].y = love.math.random(1, 25)

            print(apple[1].x)
            print(apple[1].y)

            score = score + 1

            -- increases size of the snake
            table.insert(snake, 1, {x= nextXposition, y= nextYposition})
       end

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
            love.graphics.setColor(0.2,0.2,0.2) -- black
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
    drawplease(apple[1].x, apple[1].y, "fill")

    -- prints the score
    love.graphics.setColor(1,1,1)   -- white
    love.graphics.printf(score, 20, 1, winWidth/2, "left")
end