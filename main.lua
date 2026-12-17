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

    snake = {1,1,1,1}

end

function love.update(dt)
   
end

function love.draw()
    pixelSize = 20
    gap = pixelSize - 1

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
    for segmentIndex, segment in ipairs(snake) do
        love.graphics.setColor(0,1,0)
        if snake[segment] == 1 then
            drawplease(segment, 1, "fill")
        end
    end

    

    --[[ if love.keyboard.isDown("space") then
        table.insert(snake, 5, 1)

        for x=1, 5 do
        love.graphics.setColor(0,1,0)
            if snake[x] == 1 then
                drawplease(x, 1, "fill")
            end
        end
    end ]]
end