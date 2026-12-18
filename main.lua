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
        {x = 10, y = 7},
        {x = 11, y = 7},
        {x = 12, y = 7},
        {x = 13, y = 7},
    }

    speed = 0.2
    timer = 0
end

function love.update(dt)
    

    if love.keyboard.isDown("right") then
        for i, segment in ipairs(shape) do
            segment.x = segment.x + speed
        end
    end

    if love.keyboard.isDown("left") then
        for i, segment in ipairs(shape) do
            segment.x = segment.x - speed
        end
    end

    check = false
    if love.keyboard.isDown("up") then
        if check == false then
            table.remove(shape, 4)
            check = true
        end
        if check == true then
            table.insert(shape, 1, {x = 10, y = 6})
        end
    end

    if love.keyboard.isDown("down") then
        shape[1].y = shape[1].y + speed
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