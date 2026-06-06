with Ada.Text_IO;   use Ada.Text_IO;
with GNATCOLL.JSON; use GNATCOLL.JSON; -- with "gnatcoll_core";

procedure ada_json is
   type Date is record
      Year  : Integer range 0 .. 3000 := 0;
      Month : Integer range 0 .. 12 := 0;
      Day   : Integer range 0 .. 31 := 0;
   end record;

   type Date_Index is range 0 .. 10;
   type Dates is array (Date_Index) of Date;
   function Create (Value : Date) return JSON_Value is
      My_Value : JSON_Value := Create_Object;
   begin
      My_Value.Set_Field ("Year", Create (Value.Year));
      My_Value.Set_Field ("Month", Create (Value.Month));
      My_Value.Set_Field ("Day", Create (Value.Day));
      return My_Value;
   end Create;

   Example_Date  : Date := (Year => 2026, Month => 3, Day => 31);
   Example_Dates : Dates := (others => Example_Date);
   My_JSON_Obj   : JSON_Value := Create_Object;
   My_JSON_Array : JSON_Array := Empty_Array;
   My_Int        : Integer := 10;
   F             : File_Type;
   File_Name     : constant String := "dates.json";

begin
   Put_LIne ("JSON object with set field:");
   My_JSON_Obj.Set_Field ("field2", "myValue2");
   My_JSON_Obj.Set_Field ("field", Create (My_Int));
   Put_Line (My_JSON_Obj.Write);

   Put_LIne ("");
   My_JSON_Obj := Create_Object;

   Put_LIne ("JSON object with a Date:");
   My_JSON_Obj.Set_Field ("Date", Create (Example_Date));
   Put_Line (My_JSON_Obj.Write);

   Put_LIne ("");
   My_JSON_Obj := Create_Object;

   Put_LIne ("JSON object with an array of a Date:");
   for J of Example_Dates loop
      Append (My_JSON_Array, Create (J));
   end loop;
   My_JSON_Obj.Set_Field ("Dates", My_JSON_Array);
   My_JSON_Obj.Set_Field ("customField", Create (My_Int));
   My_JSON_Obj.Set_Field ("1customField", Create (My_Int));

   Create (F, Out_File, File_Name);
   Put_Line ("JSON object to file: " & Name (F));
   Put_Line (F, My_JSON_Obj.Write (False));
   Close (F);

   Put_Line
     (" -Note JSON-fields are alphabetical ordered and not depended on Append or Set_Field order");

end ada_json;