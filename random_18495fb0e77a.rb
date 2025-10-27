#!/usr/bin/env ruby

# 创建一个示例数组
arr = ['apple', 'banana', 'cherry', 'date', 100, 200, 3.14, 'ruby']

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组："
arr.each do |element|
  puts element
end

# 使用map块遍历数组并打印每个元素（另一种方式）
puts "\n使用map块遍历数组："
arr.map { |item| puts "元素: #{item}" }

# 使用select块筛选并打印某些元素
puts "\n使用select块筛选字符串类型的元素："
arr.select { |item| item.is_a?(String) }.each { |item| puts "字符串元素: #{item}" }