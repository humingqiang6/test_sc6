-- 学生成绩表
local students = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local total = 0
local count = #students

for i, student in ipairs(students) do
    total = total + student.score
end

local average = total / count

-- 生成随机文件名
math.randomseed(os.time())
local random_name = string.format("grades_%08x.lua", math.random(0x7FFFFFFF))

-- 构建输出内容
local output = string.format([[
-- 学生成绩数据
-- 生成时间: %s

local student_grades = {
]], os.date("%Y-%m-%d %H:%M:%S"))

for i, student in ipairs(students) do
    output = output .. string.format('    {name = "%s", score = %d},\n', student.name, student.score)
end

output = output .. string.format([[
}}

-- 统计信息
local total_students = %d
local total_score = %d
local average_score = %.2f

return {
    grades = student_grades,
    total = total_students,
    average = average_score
}
]], count, total, average)

-- 写入文件
local file = io.open(random_name, "w")
if file then
    file:write(output)
    file:close()
    print(string.format("成功创建文件: %s", random_name))
    print(string.format("学生人数: %d", count))
    print(string.format("总分: %d", total))
    print(string.format("平均分: %.2f", average))
else
    print("文件创建失败")
end
