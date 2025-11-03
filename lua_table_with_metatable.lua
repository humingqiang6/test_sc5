-- Define a table with methods
local my_table = {}
my_table.value = 0

-- Define methods for the table
function my_table:set_value(v)
    self.value = v
end

function my_table:get_value()
    return self.value
end

function my_table:add(v)
    self.value = self.value + v
end

function my_table:subtract(v)
    self.value = self.value - v
end

function my_table:__tostring()
    return "Value: " .. tostring(self.value)
end

-- Create a metatable with methods
local meta = {
    __index = my_table,  -- This allows access to the methods
    __tostring = my_table.__tostring,
    __add = function(t1, t2)
        local new_table = {value = t1.value + t2.value}
        setmetatable(new_table, meta)
        return new_table
    end,
    __sub = function(t1, t2)
        local new_table = {value = t1.value - t2.value}
        setmetatable(new_table, meta)
        return new_table
    end
}

-- Create an instance and set its metatable
local obj1 = {value = 10}
setmetatable(obj1, meta)

local obj2 = {value = 5}
setmetatable(obj2, meta)

-- Demonstrate the functionality
print("Initial values:")
print("obj1: " .. tostring(obj1))
print("obj2: " .. tostring(obj2))

obj1:add(7)
print("\nAfter adding 7 to obj1:")
print("obj1: " .. tostring(obj1))

obj2:subtract(2)
print("\nAfter subtracting 2 from obj2:")
print("obj2: " .. tostring(obj2))

local obj3 = obj1 + obj2
print("\nAfter adding obj1 and obj2:")
print("obj3: " .. tostring(obj3))

local obj4 = obj1 - obj2
print("\nAfter subtracting obj2 from obj1:")
print("obj4: " .. tostring(obj4))

-- Return the table structure for use as a module
return my_table