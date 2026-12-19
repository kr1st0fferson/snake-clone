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
    shape = {
        {x = 10, y = 20},
        {x = 11, y = 20},
        {x = 12, y = 20},
        {x = 13, y = 20},
    }

    timer = 0
    nextDirection = ''
end

function love.update(dt)

    if love.keyboard.isDown("left") then
        nextDirection = 'left'
    end

    -- snake moves every 0.15 seconds.
    timer = timer + dt
    if timer >= 1 then
        timer = 0

        -- snake will continuously move right until off screen/direction changes.
        if nextDirection == 'left' then
            for i, segment in ipairs(shape) do
                segment.x = segment.x - 1
            end
        end

        if nextDirection == 'up' then
            for i, segment in ipairs(shape) do
                segment.y = segment.y - 1
            end
        end

        -- snake will face up
        if love.keyboard.isDown("up") then
            nextDirection = 'up'
            for i, segment in ipairs(shape) do
                love.timer.sleep(1)
                value = shape[1].x
                table.remove(shape, 4)
                table.insert(shape, 1, {x = value, y = shape[1].y - 1})
            end
        end
    end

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
            love.graphics.setColor(0.2,0.2,0.2)
            drawplease(x, y, "line")
        end
    end

    -- for drawing snake
    for i, segment in ipairs(shape) do
        love.graphics.setColor(0,1,0)
        drawplease(segment.x, segment.y, "fill")
    end
end

