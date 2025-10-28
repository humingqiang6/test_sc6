-- Lua表存储学生成绩并计算平均分

-- 创建一个包含学生成绩的表
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分的函数
function calculate_average(grades)
    local total = 0
    for i, student in ipairs(grades) do
        total = total + student.score
    end
    return total / #grades
end

-- 输出所有学生信息
print("学生成绩列表：")
for i, student in ipairs(student_grades) do
    print("姓名: " .. student.name .. ", 成绩: " .. student.score)
end

-- 计算并输出平均分
local average = calculate_average(student_grades)
print("\n平均分: " .. string.format("%.2f", average))

-- 返回成绩表和平均分（以便在其他地方使用）
return {
    grades = student_grades,
    average = average
}