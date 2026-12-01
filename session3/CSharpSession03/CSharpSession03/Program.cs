namespace CSharpSession03
{
    internal class Program
    {
        static void Main(string[] args)
        {
            #region Parse () And TryParse()
            #region Parse
            //string validAge = "22";

            //int parsed = int.Parse(validAge);
            //string invalidAge = "Tenty-two";
            //int parsed = int.Parse(invalidAge);
            //Console.WriteLine(parsed); 
            #endregion
            #region TryParse()
            //string invalidAge = "Tenty-two";
            //if (int.TryParse(invalidAge, out int Result))
            //{
            //    Console.WriteLine($"Parsed:{Result}");
            //}
            //Console.WriteLine(Result);
            ////else
            //    {
            //    Console.WriteLine($"Could Not Parse {invalidAge} Into A Number");
            //    }
            #endregion

            #endregion
            #region ToString()
            //int age = 21;
            //double gpa = 3.75;
            //// Every Value Can Be Turned Into   A string  With ToString()
            //string ageText = age.ToString();
            //string gpaText = gpa.ToString("F1");//Format:1 decimal Place
            //int Value = age + 10;
            //Console.WriteLine(Value);
            //ageText = age.ToString() + 10;// String Concatincation 2110
            //Console.WriteLine(ageText);

            //DateTime today = DateTime.Now;
            //Console.WriteLine(today.ToString("dd/MM/yyyy"));
            //Console.WriteLine(today.ToString("HH:mm:ss"));//05/43/24
            #endregion
            #region Boxing And UnBoxing
            //int score = 95;
            ////Boxing :Value Type => stored Inside An Object on The Heap
            //object boxedScore = score;//Boxing
            ////------
            ////UnBoxing:object => back To The Original ValueType(needs an Exlicict Cast)
            //int unboxedScore = (int)boxedScore;
            ////-------------------
            ////Invalid UnBoxing

            //object obj = 10;
            //double d =(double) (int) obj;//Unsafe
            //Console.WriteLine(d);

            #endregion
            #region Controll Statements
            #region Conditional Statements
            #region Logical Operators
            /*
             * Operators
             *
             * Logical Operators:
             * Short-circuit evaluation means C# stops checking conditions
             * as soon as it already knows the final result, making the program
             * faster and avoiding unnecessary work.
             *
             * &&  => Logical AND
             *        Both conditions must be true.
             *        true && true   => true
             *        true && false  => false
             *
             * ||  => Logical OR
             *        At least one condition must be true.
             *        true || false  => true
             *        false || false => false
             *
             * !   => Logical NOT
             *        Reverses the boolean value.
             *        !true  => false
             *        !false => true
             *
             * Bitwise Operators:
             * &   => Bitwise AND
             *        Compares each bit of two numbers.
             *        With bool, evaluates BOTH conditions (no short-circuit).
             *
             * |   => Bitwise OR
             *        Compares each bit of two numbers.
             *        With bool, evaluates BOTH conditions (no short-circuit).
             */
            #endregion
            #region If
            #region if, else else If
            //int grade = 75;
            //if(grade>=90)

            //    Console.WriteLine("A");
            //else if (grade>=80)
            //    Console.WriteLine("B");
            //else if(grade>=70)
            //    Console.WriteLine("C");
            //else
            //    Console.WriteLine("F"); 

            #endregion
            #region Nested If
            //string userName = "admin";
            //string password = "1234";
            // if(userName=="admin")
            //{
            //    if(password=="1234")
            //    {
            //        Console.WriteLine("Login SuccessFul");
            //    }
            //    else
            //    {
            //        Console.WriteLine("Wrong Password");
            //    }
            //}
            //else
            //{
            //    Console.WriteLine("User Not Found");
            //}
            #endregion
            #endregion
            #region Switch
            #region Switch With int
            //bool isParsed = int.TryParse(Console.ReadLine(), out int option);
            //if(isParsed)
            //{
            //    switch(option)
            //    {
            //        case 1:
            //            Console.WriteLine("Home");
            //            break;
            //        case 2:
            //            Console.WriteLine("Profile");
            //            break;
            //        case 3:
            //            Console.WriteLine("Messages");
            //            break;
            //        case 4:
            //            Console.WriteLine("Settings");
            //            break;
            //        case 5:
            //            Console.WriteLine("Notifications");
            //            break;
            //        case 6:
            //            Console.WriteLine("Friends");
            //            break;
            //        case 7:
            //            Console.WriteLine("Photos");
            //            break;
            //        case 8:
            //            Console.WriteLine("Videos");
            //            break;
            //        case 9:
            //            Console.WriteLine("Help");
            //            break;
            //        case 10:
            //            Console.WriteLine("Logout");
            //            break;
            //        default:
            //            Console.WriteLine("Invalid option");
            //            break;


            //    }
            //}
            #endregion
            #region Switch With string
            ////No Jump Table Created
            //// String Values Are Not Converted into A jump table
            ////The Compiler typically uses string hashing and equality cmmparison To Determine The Matching Case
            //Console.WriteLine("Please Enter The Role");
            //string role = Console.ReadLine();
            // switch(role)
            //{
            //    case "Admin":
            //        Console.WriteLine("Full Access");
            //        break;
            //    case "Teacher":
            //        Console.WriteLine("Can Manage Courses");
            //        break;
            //    case "Student":
            //        Console.WriteLine("Can Biew Courses");
            //        break;
            //    default:
            //        Console.WriteLine("UnKnown Role");
            //        break;

            //}
            #endregion
            #region Switch Statement With Type Pattern + Case guard( when  clause)
            //object grade = 59.5;
            //switch(grade)
            //{
            //    case int g when g >= 85:
            //        // if(grade is int g &&>=85)
            //        Console.WriteLine($"Integer Grade:{g} => Excellent");
            //        break;

            //    case double g when g >= 90:

            //        Console.WriteLine($"Double Grade:{g} => OutStanding");
            //        break;
            //    case double g when g >=50:

            //        Console.WriteLine($"Double Grade:{g} =>Pass");
            //        break;
            //    default:
            //        Console.WriteLine("Fail");
            //        break;



            //}

            #endregion
            #region Switch Expression
            //char grade = 'A';
            //string result = grade switch
            //{
            //    'A' or 'B' => "Excellent",
            //    'C' => "Good",
            //    'D' => "Pass",
            //    _ => "Fail"
            //};
            //Console.WriteLine(result);
            #endregion


            #endregion
            #region Ternary Operator(?:)
            //int pages = 458;
            ////  5>4    if=>        else
            //// condition?valueIfTrue: valueIf false
            //// if The Condition is true, return The First value; otherwise, return the sceond value
            //string sizeLabel = pages > 300 ? "long Book" : "Short Book";
            #endregion

            #endregion
            #region Loop Statements(For,While,Do-While,foreach)
            //int[] Numbers = [10, 20, 30, 40,];
            #region For
            //// Use When You Know The Number Of iterations
            //for (int i = 0; i <Numbers.Length; i++)
            //{
            //    Console.WriteLine($"Index{i}={Numbers[i]}");
            //}
            //Console.WriteLine("===Multiplication Table===");
            //for (int row = 1; row <=3 ; row++)
            //{
            //    for (int col = 1; col <=3; col++)
            //    {
            //        Console.WriteLine($"{row*col}\t");
            //    }
            //    Console.WriteLine();//Move To The next row
            //}
            #endregion
            #region For each
            //loop through each element in The collection
            //foreach (int Number in Numbers)
            //{
            //    Number = Number + 10;//Invalid behavior
            //    Console.WriteLine(Number);
            //}
            #endregion
            #region While
            ////Repeats While The Condition is true;
            //int index = 0;
            //while(index<Numbers.Length)
            //{
            //    Console.WriteLine(Numbers[index]);
            //    index++;
            //}
            #endregion
            #region Do-While
            //int count = 0;
            //do
            //{
            //    Console.WriteLine($"Attempt {count + 1}");
            //    count++;
            //} while (count < 2);
            //Console.WriteLine("Loops");
            #endregion
            #endregion
            #region Jump Statements
            #region Break
            //int luckyNumber = 7;
            //for (int i = 1; i <=10; i++)
            //{
            //    if(i==luckyNumber)
            //    {
            //        Console.WriteLine("Lucky Number Found");
            //        break;
            //    }
            //    Console.WriteLine($"Checking{i}");
            //}
            #endregion
            #region Continue
            //for (int i = 1; i <= 10; i++)
            //{
            //    if (i % 2 == 0)
            //        continue;
            //    Console.WriteLine(i);
            //}
            #endregion
            #region Return
            /*
             * static void Login(string password)
             * {
             * if(paswword!="1234)
             * {
             *  Console.WriteLine("Wrong Password")
             *  return;
             * }
             * }
             * 
             * 
             * 
             * 
             * */
            #endregion
            #region Go To With Switch
            //int Month = 12;
            //switch(Month)
            //{
            //    case 12:
            //    case 1:
            //    case 2:
            //        Console.WriteLine("Winter");
            //        break;
            //    case 3:
            //        goto case 12;
            //    default:
            //        Console.WriteLine("Another Season");
            //        break;
            //}
            #endregion
            #endregion
            #endregion

        }
    }
}
