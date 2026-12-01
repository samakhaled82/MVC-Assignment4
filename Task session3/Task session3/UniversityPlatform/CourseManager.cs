using System;
using System.Collections.Generic;
using System.Text;

namespace Task_session3.UniversityPlatform
{
    internal class CourseManager
    {
        public Dictionary<string, Course> CourseCatalog { get; set; } = new Dictionary<string, Course>();

        
        public List<Student> EnrolledStudents { get; set; } = new List<Student>();

        
        public Queue<Student> Waitlist { get; set; } = new Queue<Student>();

        
        public Stack<string> ActionHistory { get; set; } = new Stack<string>();

        private int courseCapacity = 3; 

        
        public void AddCourseToCatalog(Course course)
        {
            if (!CourseCatalog.ContainsKey(course.CourseCode))
            {
                CourseCatalog.Add(course.CourseCode, course);
            }
        }

        
        public void RegisterStudent(Student student)
        {
            if (EnrolledStudents.Count < courseCapacity)
            {
                EnrolledStudents.Add(student);
                ActionHistory.Push($"Enrolled Student ID: {student.Id} ({student.Name})");
                Console.WriteLine($" Enrolled: {student.Name}");
            }
            else
            {
                Waitlist.Enqueue(student);
                ActionHistory.Push($"Waitlisted Student ID: {student.Id} ({student.Name})");
                Console.WriteLine($" Course full! {student.Name} added to Waitlist.");
            }
        }

        
        public void DropStudent(Student student)
        {
            if (EnrolledStudents.Contains(student))
            {
                EnrolledStudents.Remove(student);
                ActionHistory.Push($"Dropped Student ID: {student.Id}");
                Console.WriteLine($"\n Dropped: {student.Name}");

                
                if (Waitlist.Count > 0)
                {
                    Student nextStudent = Waitlist.Dequeue();
                    EnrolledStudents.Add(nextStudent);
                    ActionHistory.Push($"Promoted from Waitlist ID: {nextStudent.Id}");
                    Console.WriteLine($" Waitlist Auto-Promoted: {nextStudent.Name} is now Enrolled!");
                }
            }
        }

        
        public void UndoLastAction()
        {
            if (ActionHistory.Count > 0)
            {
                string lastAction = ActionHistory.Pop();
                Console.WriteLine($"↩️ UNDO Action: {lastAction}");
            }
            else
            {
                Console.WriteLine("No actions to undo.");
            }
        }
    
}
}
