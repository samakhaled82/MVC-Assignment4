using System;
using System.Collections.Generic;
using System.Text;

namespace c_task_session3
{
    internal class User
    {
        public string StudentName { get; set; }
        public string StudentAge { get; set; }
        public string StudentGrade1 { get; set; }
        public string StudentGrade2 { get; set; }
        public string StudentGrade3 { get; set; }

        public User(string studentName, string studentAge, string studentGrade1, string studentGrade2, string studentGrade3)
        {
            StudentName = studentName;
            StudentAge = studentAge;
            StudentGrade1 = studentGrade1;
            StudentGrade2 = studentGrade2;
            StudentGrade3 = studentGrade3;
        }
    }
}
