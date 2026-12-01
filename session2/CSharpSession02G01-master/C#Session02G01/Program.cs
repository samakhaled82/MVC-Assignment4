namespace C_Session02G01
{
    internal class Program
    {
        static void Main(string[] args)
        {
            #region Object
            // object obj;
            //Declare For Variable |Reference Type From Type object  Refer  To Null;
            /*This Reference 'obj' Can Refer To An Insatnce From object Type or Any Type
           Data Type Inherit From Object*/
            // CLR=> Will Allocate 4 Byte At Stack
            //0 Bytes At Heap 
            //obj = "Hello";
            //obj = 5.7;
            //obj = true;
            //Every Type in C# (int, string, Your own Calsses)
            // derives From System.Object;
            //--------------------
            //Student student= new Student();
            //student.Name = "Rana";
            //student.Age = 20;
            //Console.WriteLine($"Student={student.Name}");
            //object asObject = student; // A Student Is An Object
            //Console.WriteLine($"Student Name={asObject.Name}");//Invalid

            #endregion
            #region The Universal Methods
            #region To String
            //Student student = new Student() { Name = "Salma", Age = 25 };
            //Console.WriteLine(student);
            // Calling  To String Of Object

            //int X = 100;
            //Console.WriteLine(X.ToString());//100
            // Calling ToString int

            //object Number = 123 ;
            //Console.WriteLine(Number.ToString());
            //Calling To string Of Object
            //Calling ToString Of Int
            #endregion
            #region Equals()
            //Student Std01 = new Student() { Name = "Rana", Age = 20 };
            //Student Std02 = new Student() { Name = "Rana", Age = 20 };
            //Console.WriteLine(Std01.Equals(Std02));//False
            //// Calling Equals  Of Object (References)

            //int X = 10;
            //int Y = 10;
            //Console.WriteLine(X.Equals(Y));
            //Console.WriteLine(X.Equals(Y));//True;
            ////Calling Equals Of int[Values]

            //object Number01 = 10;
            //object Number02 = 10;
            //Console.WriteLine(Number01.Equals(Number02));//True
            // Calling Equals If int [Values]
            #endregion
            #region GetHashCode()
            //Student Std01 = new Student() { Name = "Rana", Age = 20 };
            //Student Std02 = new Student() { Name = "Rana", Age = 20 };
            //Console.WriteLine(Std01.GetHashCode());
            //Console.WriteLine(Std02.GetHashCode());
            //int X = 10;
            //int Y = 20;

            //Console.WriteLine(X.GetHashCode());
            //Console.WriteLine(Y.GetHashCode());

            //object Number01 = 10;
            //object Number02 = 10;
            //Console.WriteLine(Number01.GetHashCode());
            //Console.WriteLine(Number02.GetHashCode());
            #endregion
            #region GetType()
            //Student Std01 = new Student() { Name = "Rana", Age = 20 };
            //Console.WriteLine(Std01.GetType());

            //int X = 20;
            //Console.WriteLine(X.GetType());
            //object Number = 10;
            //Console.WriteLine(Number.GetType());
            #endregion

            #endregion
            #region Error Types
            //1)Compile-Time Error:Code That Won't Even Build .UnCommenting This Breaks The Build
            //int age = "twenty one";
            //Console.WriteLin("Hello");
            // string str = 'Route';

            //2)RunTime error:valid Code That Fails While Running
            //int X = 10;
            //int Y = 0;
            //Console.WriteLine(X/Y);

            //3)Logical Error:Code Runs Fine But Gives The Wrong Result
            //int total = 1 + 2 + 3;
            //int Avg = total / 2;
            //Console.WriteLine(Avg);//Compile And Runs , But Wrong Result
            #endregion
            #region Error Handling
            //int totalStudents = 0;
            //int totalScore = 100;
            //try
            //{
            //    int average = totalScore / totalStudents;
            //}
            ////catch (DivideByZeroException ex)
            ////{

            ////    Console.WriteLine($"Caught Exception:{ex.Message}");
            ////}
            ////catch (FormatException ex)
            ////{
            ////    Console.WriteLine("Please Enter A Valid Number");
            ////    Console.WriteLine(ex.Message);
            ////}
            //catch (Exception ex)
            //{
            //    //Handles Any Other Exception
            //    Console.WriteLine("An Unexpected error  Occured");
            //    Console.WriteLine(ex.Message);
            //}
            // finally
            //{
            //    //Finally Always Runs Whether An Exception  Happened Or Not
            //    Console.WriteLine("Fininshed Attempting ToCalculte The average");
            //}
            #endregion
            #region Implicict Conversions
            ////Safe,Automatic Conversions:smallertype-=>bigger type / no data loss
            //int score = 90;
            //double scoreAsDouble = score;//int -=> double  (Implicit Casting)
            //float x = 2.2f;
            //double y = x; //Safe


            #endregion
            #region Explicit Casting
            ////Risky Conversion:bigger Type-=> samller Type, Possible Data loss, 
            //double gpa = 3.9;
            //int roundedDownGpa = (int)gpa;//Explicict Casting
            //Console.WriteLine(roundedDownGpa);

            //double a = 2.2;
            //float m = (float)a;
            #endregion
            #region Convert
            //Convert.AnyFunction() => Converst Between Types, and Handles Null Gracefully(returns 0/false)

            //string ageText = "21";
            //int ageInt = Convert.ToInt32(ageText);
            //Console.WriteLine(ageInt);
            //double ageDouble = Convert.ToDouble(ageText);

            //--------
            //double X1 = 10.6;
            //double X2 = 10.4;
            //int Y1 = Convert.ToInt32(X1);//11
            //Console.WriteLine(Y1);
            //int Y2 = Convert.ToInt32(X2);//10
            //Console.WriteLine(Y2);
            #endregion
        }
    }
}
