-- Ada program demonstrating task parallelism with message printing
with Ada.Text_IO; use Ada.Text_IO;
with Ada.Calendar; use Ada.Calendar;
with Ada.Numerics.Float_Random;

procedure parallel_messages_task_8372 is
   use Ada.Numerics.Float_Random;

   -- Task type for printing messages in parallel
   task type Message_Task is
      entry Start(Msg: String);
   end Message_Task;

   -- Task body implementation
   task body Message_Task is
      My_Message : String(1..100);
      Msg_Length : Natural;
      Gen : Generator;
   begin
      accept Start(Msg: String) do
         My_Message(1..Msg'Length) := Msg;
         Msg_Length := Msg'Length;
      end Start;

      -- Generate random delay to demonstrate parallelism
      Reset(Gen);
      delay Duration(Random(Gen) * 2.0); -- Random delay up to 2 seconds

      Put_Line("Task executing: " & My_Message(1..Msg_Length));
      
      -- Additional messages to show parallel execution
      for I in 1..3 loop
         delay 0.5;
         Put_Line("Task " & My_Message(1..Msg_Length) & " - iteration " & Integer'Image(I));
      end loop;
   end Message_Task;

   -- Declare multiple task instances
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   Put_Line("Starting parallel tasks demonstration...");
   
   -- Start each task with different messages
   Task1.Start("Hello from Task 1");
   Task2.Start("Greetings from Task 2");
   Task3.Start("Salutations from Task 3");
   
   Put_Line("All tasks initiated. Waiting for completion...");
   
   -- The main procedure will terminate when all tasks complete
   Put_Line("Program completed successfully!");
end parallel_messages_task_8372;