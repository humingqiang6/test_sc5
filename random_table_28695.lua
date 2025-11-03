-- Lua table with methods and metatable
local Car = {}
Car.__index = Car

-- Constructor
function Car:new(make, model, year)
    local obj = {
        make = make,
        model = model,
        year = year,
        speed = 0
    }
    setmetatable(obj, self)
    return obj
end

-- Methods
function Car:start()
    print(self.make .. " " .. self.model .. " engine started!")
end

function Car:accelerate(increase)
    self.speed = self.speed + increase
    print("Accelerating... Current speed: " .. self.speed .. " km/h")
end

function Car:brake(decrease)
    self.speed = self.speed - decrease
    if self.speed < 0 then
        self.speed = 0
    end
    print("Braking... Current speed: " .. self.speed .. " km/h")
end

function Car:getInfo()
    return self.year .. " " .. self.make .. " " .. self.model
end

-- Metamethods
function Car.__tostring(car)
    return car:getInfo() .. " (Speed: " .. car.speed .. " km/h)"
end

function Car.__add(car1, car2)
    -- Adding two cars creates a new car with combined attributes
    local combined_make = car1.make .. "-" .. car2.make
    local combined_model = car1.model .. "-" .. car2.model
    local avg_year = math.floor((car1.year + car2.year) / 2)
    return Car:new(combined_make, combined_model, avg_year)
end

function Car.__eq(car1, car2)
    return car1.make == car2.make and 
           car1.model == car2.model and 
           car1.year == car2.year
end

-- Create instances
local my_car = Car:new("Toyota", "Camry", 2020)
local friend_car = Car:new("Honda", "Civic", 2019)

-- Test the functionality
print("Created cars:")
print("My car: " .. tostring(my_car))
print("Friend's car: " .. tostring(friend_car))

print("\nTesting methods:")
my_car:start()
my_car:accelerate(30)
my_car:accelerate(20)
my_car:brake(10)

print("\nTesting metamethods:")
local combined_car = my_car + friend_car
print("Combined car: " .. tostring(combined_car))

print("\nTesting equality:")
print("My car equals friend's car: " .. tostring(my_car == friend_car))

-- Return the Car class
return Car