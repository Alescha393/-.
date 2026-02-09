-- === НАСТРОЙКИ ===
local width = 9      -- ширина поля
local length = 20    -- длина поля
local seedName = "minecraft:wheat_seeds"

-- === ФУНКЦИИ ===

local function refuelIfNeeded()
    if turtle.getFuelLevel() < 100 then
        turtle.select(16)
        turtle.refuel(1)
    end
end

local function selectSeeds()
    for i = 1, 16 do
        local item = turtle.getItemDetail(i)
        if item and item.name == seedName then
            turtle.select(i)
            return true
        end
    end
    return false
end

local function harvestAndPlant()
    local success, data = turtle.inspectDown()

    if success and data.state and data.state.age == 7 then
        turtle.digDown()
        if selectSeeds() then
            turtle.placeDown()
        end
    end
end

local function forward()
    refuelIfNeeded()
    turtle.forward()
end

-- === ОСНОВНАЯ ЛОГИКА ===

while true do
    for l = 1, length do
        for w = 1, width - 1 do
            harvestAndPlant()
            forward()
        end
        harvestAndPlant()

        -- переход на следующий ряд
        if l < length then
            if l % 2 == 1 then
                turtle.turnRight()
                forward()
                turtle.turnRight()
            else
                turtle.turnLeft()
                forward()
                turtle.turnLeft()
            end
        end
    end

    -- возврат домой
    turtle.turnLeft()
    turtle.turnLeft()
    for i = 1, length - 1 do forward() end
    turtle.turnLeft()
    turtle.turnLeft()

    sleep(120) -- ждать 2 минуты пока вырастет
end
