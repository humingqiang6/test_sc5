with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;

procedure Task_Parallel_Print is
   -- 随机数生成器
   package Random_Generator is new Ada.Numerics.Float_Random;
   Gen : Random_Generator.Generator;

   -- 定义任务类型
   task type Print_Task (ID : Integer) is
      entry Start;
   end Print_Task;

   -- 任务实现
   task body Print_Task is
      Delay_Time : Float;
   begin
      accept Start do
         -- 生成随机延迟时间
         Delay_Time := Random_Generator.Random(Gen) * 2.0; -- 0-2秒随机延迟
      end Start;
      
      -- 等待随机时间
      delay Duration(Delay_Time);
      
      -- 打印消息
      Put_Line("Task" & Integer'Image(ID) & " is printing message after" & 
               Float'Image(Delay_Time) & " seconds.");
   end Print_Task;

   -- 创建任务实例
   Task_1 : Print_Task(1);
   Task_2 : Print_Task(2);
   Task_3 : Print_Task(3);
   Task_4 : Print_Task(4);
   Task_5 : Print_Task(5);

begin
   Put_Line("Starting parallel tasks...");
   
   -- 启动所有任务
   Task_1.Start;
   Task_2.Start;
   Task_3.Start;
   Task_4.Start;
   Task_5.Start;
   
   Put_Line("All tasks started. Waiting for completion...");
   
   -- 等待所有任务完成（隐式）
   null;
end Task_Parallel_Print;