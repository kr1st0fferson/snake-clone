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

    snake = {}
    snake.shape = {
        {0},
        {0},
        {1},
        {1},
        {1},
        {1},
    }
    snake.pos = {10,10}
    snake.length = 4
end

function love.update(dt)
   --[[  if love.keyboard.isDown("up") then
        table.insert(snake.shape)
   end ]]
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
    for i, segment in ipairs(snake.shape) do
        if snake.shape[i][1] == 1 then
            love.graphics.setColor(0,1,0)
            drawplease(i, 10, "fill")
        end
    end

end