namespace Session01C_Basics
{
    internal class Program
    {
        //Entry Point
        
        static void Main(string[] args)
        {
            //Comment_Demo();
            //Variable_Demo();
            //Scope_Demo();
            //Naming_Demo();
            //ValueType_Demo();
            ReferenceTypes_Demo();

            Console.WriteLine("\nPress Any Key To Exit");
            Console.ReadKey();
        }
        #region Comments In C#
        // This Is A Single Line Comment
        // We Use Comments  To Explain  Code To Other Developers

         /*This Is  Multi Line Comment 
          * In C#*/

        /// <summary>
        /// XML Docuemntation Comment:Shows Up A tooltip  Help In Vs
        ///  This Method Prints A Welcome Message  For Our Students
        /// </summary>
         static void Comment_Demo()
        {
            Console.WriteLine("=====Comments=====");
            Console.WriteLine("Welcome, Students");
        }

        #endregion
        #region Declaring Varaibles
        static void Variable_Demo()
           
        {
            Console.WriteLine("\n=== Declaring Variables ===");
            //A Variable = A Named Storage Location For A Value;
            // Syntax Type Name = Value
            // Pasacal => 

            string StudentName = "Ahmed";
            int studentAge = 21;
            double studentGPA = 3.73;
            //  int 3X = 5;//Invalid bc we start with num
            Console.WriteLine($"Name:{StudentName},Age:{studentAge},GPA:{studentGPA}");
        }
        #endregion
        #region Variable-Scope (Class- Method-Block)
        //Class -Level Variable (A"Filed") : Visible To Every Method In The Class
        static string schoolName = "Cairo Institue";
         static void Scope_Demo()
        {
            Console.WriteLine("\n=== Variable Scope ===");
            //Method-Level Variable :Only Inside This Method
            string studentName = "Sara";
            Console.WriteLine($"{studentName}Studies At:{schoolName}");

             if(true)
            {
                //Block Level Variable: Only Visible  Inside This {} Block
                int bounsPoints = 5;
                Console.WriteLine($"Bonus Points Inside Block :{bounsPoints}");
            }
          
            //bounsPoints Is Not Accessible Here = It is Only Lived Inside The If-Block
            //studentName Is Accessible Here - We Are Still Inside Scope_Demo
            Console.WriteLine($"{studentName}Is Still Visible  In The Method");

           
        }

        #endregion
        #region Naming Things In C#
        static void Naming_Demo()
        {
            Console.WriteLine("\n===Naming Thing ===");
            //Local variables & method paramerters :camelCase
            int studentScore = 90;
            // Calsses, Methods, Properties:PascaleCase;
            Student student = new Student();
            student.FullName = "Rana Hatem";
            student.PrintInfo();
            // Names Should Be Clear And Meaningful 
            Console.WriteLine($"studentScore(camelCase local variable):{studentScore}");

        }
        #endregion
        #region Value Types
        static void ValueType_Demo()
        {
            Console.WriteLine("\n=== Value Type===");
            //Value Type  holds  data directly . Copying  them Copies The Value
            int age = 20;
            double gpa = 3.5;
            bool isparsed = true;
            char grade = 'A';
            int copiedAge = age;//This is s real, independent copy
            copiedAge = 25;
            Console.WriteLine($"age:{age},copiedAge:{copiedAge}=> Chaning The Copy Did not Change Age");
            Console.WriteLine($"gpa:{gpa},isparsed:{isparsed},grade:{grade}");
        }
        #endregion
        #region Reference Types
        static void ReferenceTypes_Demo()
        {
            Console.WriteLine("\n=== Refrence Types===");
            //Refrence Types Hold A A pointer To The Data , Copying Them  Copies The Reference
            Student student01 = new Student();
            student01.FullName = "Rana";
            Student student02 = student01;//Both Variables Now Point To The Same Object
            student02.FullName = "sara";
            Console.WriteLine($"student01.FullName:{student01.FullName}");
            Console.WriteLine($"student02.FullName:{student02.FullName}");
            Console.WriteLine("Both Cahnged, Because They Reference The Same Object");
            // string  is  a referencetype , 
            string schoolMotoo = "Learn.Build.Grow";
            Console.WriteLine($"Motto:{schoolMotoo}");
        }

        #endregion



    }
}
