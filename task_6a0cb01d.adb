with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Float_Random; use Ada.Numerics.Float_Random;
with Ada.Calendar; use Ada.Calendar;

procedure Parallel_Messages is
   -- 生成随机数生成器
   Gen : Generator;

   -- 定义任务类型
   task type Message_Task is
      entry Start(Msg : String; Delay_Time : Duration);
   end Message_Task;

   -- 任务实现
   task body Message_Task is
      Message : String(1..100);
      Len : Natural;
      Delay_Dur : Duration;
   begin
      accept Start(Msg : String; Delay_Time : Duration) do
         Message(1..Msg'Length) := Msg;
         Len := Msg'Length;
         Delay_Dur := Delay_Time;
      end Start;
      
      delay Delay_Dur;
      Put_Line("Task " & Integer'Image(Task_Id) & " says: " & Message(1..Len));
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;

   -- 用于生成唯一ID的变量
   Task_Id : Integer := 1;

begin
   -- 初始化随机数生成器
   Reset(Gen);

   -- 启动任务并传递不同的消息和延迟时间
   Task_Id := 1;
   Task1.Start("Hello from task 1!", Duration(Random(Gen) * 2.0));
   
   Task_Id := 2;
   Task2.Start("Greetings from task 2!", Duration(Random(Gen) * 2.0));
   
   Task_Id := 3;
   Task3.Start("Message from task 3!", Duration(Random(Gen) * 2.0));
   
   Task_Id := 4;
   Task4.Start("Hello parallel world from task 4!", Duration(Random(Gen) * 2.0));
   
   Task_Id := 5;
   Task5.Start("Final message from task 5!", Duration(Random(Gen) * 2.0));

   -- 等待所有任务完成
   delay 3.0;
   Put_Line("All tasks completed!");
end Parallel_Messages;