with Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Messages is

   task type Message_Task is
      entry Start(Msg : String);
   end Message_Task;

   task body Message_Task is
      Local_Msg : String(1..100);
      Msg_Length : Natural;
   begin
      accept Start(Msg : String) do
         Msg_Length := Msg'Length;
         Local_Msg(1..Msg_Length) := Msg;
      end Start;

      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & 
           Ada.Task_Identification.Image(Ada.Task_Identification.Current_Task) & 
           " - Message: " & Local_Msg(1..Msg_Length) & " (Iteration " & Integer'Image(I) & ")");
         
         -- 短暂延迟以显示并行性
         delay 0.1;
      end loop;
   end Message_Task;

   Task1, Task2, Task3 : Message_Task;

begin
   Task1.Start("Hello from Task 1");
   Task2.Start("Greetings from Task 2");
   Task3.Start("Hi there from Task 3");

   Ada.Text_IO.Put_Line("Main program waiting for tasks to complete...");
   
   -- 等待所有任务完成
   delay 2.0;
   
   Ada.Text_IO.Put_Line("All tasks completed!");
end Parallel_Messages;