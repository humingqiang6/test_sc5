with Ada.Text_IO;

procedure Parallel_Task is
   task type Printer_Task;
   task body Printer_Task is
   begin
      Ada.Text_IO.Put_Line("Hello from task " & Printer_Task'Identity);
   end Printer_Task;

   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;
begin
   Ada.Text_IO.Put_Line("Main program started");
   
   -- The tasks will execute concurrently
   delay 0.1; -- Small delay to ensure tasks complete
   
   Ada.Text_IO.Put_Line("Main program ending");
end Parallel_Task;