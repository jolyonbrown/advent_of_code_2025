with Ada.Text_IO; use Ada.Text_IO;

procedure Day0101 is
   File     : File_Type;
   Line     : String (1 .. 10);
   Last     : Natural;
   Position : Integer := 50;
   Count    : Natural := 0;
   Dir      : Character;
   Distance : Integer;
begin
   Open (File, In_File, "input/day01.txt");

   while not End_Of_File (File) loop
      Get_Line (File, Line, Last);

      Dir := Line (1);
      Distance := Integer'Value (Line (2 .. Last));

      if Dir = 'L' then
         if Position = 0 then
            Count := Count + Distance / 100;
         elsif Distance >= Position then
            Count := Count + 1 + (Distance - Position) / 100;
         end if;
         Position := (Position - Distance) mod 100;
      else
         Count := Count + (Distance + Position) / 100;
         Position := (Position + Distance) mod 100;
      end if;

   end loop;

   Close (File);
   Put_Line ("Password:" & Natural'Image (Count));
end Day0101;
