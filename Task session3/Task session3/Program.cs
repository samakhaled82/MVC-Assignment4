using Task_session3.UniversityPlatform;

namespace Task_session3
{
    internal class Program
    {
        static void Main(string[] args)
        {
            CourseManager manager = new CourseManager();

            
            manager.AddCourseToCatalog(new Course("CS101", "Computer Science", 3));
            manager.AddCourseToCatalog(new Course("IS102", "Information Systems", 3));
            manager.AddCourseToCatalog(new Course("MATH101", "Calculus", 3));

            Console.WriteLine("--- 1. Registering 5 Students (Capacity is 3) ---");
            Student s1 = new Student(101, "Ahmed", 3.8);
            Student s2 = new Student(102, "Mona", 3.2);
            Student s3 = new Student(103, "Ali", 3.9);
            Student s4 = new Student(104, "Sara", 2.9);
            Student s5 = new Student(105, "Hassan", 3.6);

            manager.RegisterStudent(s1);
            manager.RegisterStudent(s2); 
            manager.RegisterStudent(s3); 
            manager.RegisterStudent(s4); 
            manager.RegisterStudent(s5); 

            
            Console.WriteLine("\n--- 2. Filtering Enrolled Students (GPA > 3.5) ---");
            Repository<Student> studentRepo = new Repository<Student>();
            foreach (var student in manager.EnrolledStudents)
            {
                studentRepo.Add(student);
            }

            
            FilterCriteria<Student> highGpaFilter = s => s.GPA > 3.5;
            var topStudents = studentRepo.Find(highGpaFilter);

            foreach (var student in topStudents)
            {
                Console.WriteLine(student);
            }

            //  (Dropp)
            Console.WriteLine("\n--- 3. Dropping Student & Auto-processing Waitlist ---");
            manager.DropStudent(s1); 

            //  (Undo)
            Console.WriteLine("\n--- 4. Undo Operations (Stack LIFO) ---");
            manager.UndoLastAction();
            manager.UndoLastAction();
        }
    }
    
}
