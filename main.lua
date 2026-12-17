function love.load()
    winWidth = 500
    winHeight = 500

    Xpos = 10
    Ypos = 10
end

function love.update(dt)
end

function love.draw()
    shape = {1,1,1,1}
    pixelSize = 20
    gap = pixelSize - 1

    for i=1, 4 do
        love.graphics.setColor(0,1,0)
        love.graphics.rectangle("fill", Xpos*pixelSize, Ypos*pixelSize, gap, gap)
    end
        
end