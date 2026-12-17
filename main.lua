function love.load()
    winWidth = 500
    winHeight = 500

    rows = 100
    cols = 100

    grid= {}

    for y=1, rows do
        grid[y] = {}
        for x=1, cols do
            grid[y][x] = 0
        end
    end
end

function love.update(dt)

end

function love.draw()
    shape = {1,1,1,1}
    pixelSize = 20
    gap = pixelSize - 1


    for y= 1, rows do
        for x=1, cols do
            love.graphics.setColor(0.2,0.2,0.2)
            love.graphics.rectangle("line", (x-1)*pixelSize, (y-1)*pixelSize, gap, gap)
        end
    end
        
    for x=1, 4 do
        love.graphics.setColor(0,1,0)
        
        if shape[x] == 1 then
            love.graphics.rectangle("fill", (x-1)*pixelSize, (1-1)*pixelSize, gap, gap)
        end
    end
end