-- 生成随机命名的Lua文件并存储学生成绩和平均分

-- 学生成绩数据
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95},
    {name = "孙八", score = 87},
    {name = "周九", score = 90},
    {name = "吴十", score = 83}
}

-- 计算平均分
local total_score = 0
local student_count = #student_grades

for i, student in ipairs(student_grades) do
    total_score = total_score + student.score
end

local average_score = total_score / student_count

-- 生成随机文件名
local random_name = "grades_" .. tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999)) .. ".lua"

-- 创建并写入文件
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩数据及平均分\n")
    file:write("local student_data = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write(string.format("        {name = \"%s\", score = %d},\n", student.name, student.score))
    end
    
    file:write("    },\n")
    file:write(string.format("    total_score = %d,\n", total_score))
    file:write(string.format("    student_count = %d,\n", student_count))
    file:write(string.format("    average_score = %.2f\n", average_score))
    file:write("}\n\n")
    file:write("return student_data\n")
    
    file:close()
    print("文件已保存为: " .. random_name)
    print("学生人数: " .. student_count)
    print("总分: " .. total_score)
    print("平均分: " .. string.format("%.2f", average_score))
else
    print("无法创建文件: " .. random_name)
end