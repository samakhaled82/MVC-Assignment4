using System.Xml.Linq;

namespace c_task_session3
{
    internal class Program
    {
        static void Main(string[] args)
        {
            Console.WriteLine("Enter student name:");
            string studentName = Console.ReadLine();

            Console.WriteLine("Enter student Age:");
            string studentAge = Console.ReadLine();

            Console.WriteLine("Enter student Grade 1:");
            string studentGrade1 = Console.ReadLine();

            Console.WriteLine("Enter student Grade 2:");
            string studentGrade2 = Console.ReadLine();

            Console.WriteLine("Enter student Grade 3:");
            string studentGrade3 = Console.ReadLine();

            User input = new User(studentName, studentAge, studentGrade1, studentGrade2, studentGrade3);
            Console.WriteLine($"Student Name: {input.StudentName}, Age: {input.StudentAge}, Grade 1: {input.StudentGrade1}, Grade 2: {input.StudentGrade2}, Grade 3: {input.StudentGrade3}");

            double totalGrades= double.Parse(studentGrade1) + double.Parse(studentGrade2) + double.Parse(studentGrade3);
            double averageGrade = totalGrades / 3;

            Console.WriteLine($"Total Grades: {totalGrades}, Average Grade: {averageGrade}");
           
            if (averageGrade >= 50)
            {
                Console.WriteLine("The student has passed.");
            }
            else
            {
                Console.WriteLine("The student has failed.");
            }


            if (int.Parse(studentAge) >= 18)

            {
                Console.WriteLine("The student is an adult.");
            }
            else
            {
                Console.WriteLine("The student is a minor.");
            }   




        }
    }
}
