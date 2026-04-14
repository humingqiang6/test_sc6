-- 学生成绩数据
-- 生成时间: 2026-04-14 10:21:09

local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95},
}}

-- 统计信息
local total_students = 5
local total_score = 438
local average_score = 87.60

return {
    grades = student_grades,
    total = total_students,
    average = average_score
}
