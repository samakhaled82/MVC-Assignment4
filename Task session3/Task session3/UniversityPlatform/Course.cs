using System;
using System.Collections.Generic;
using System.Text;

namespace Task_session3
{
    internal class Course
    {
        public string CourseCode { get; set; } 
        public string Title { get; set; }    
        public int Capacity { get; set; }       

        public Course(string courseCode, string title, int capacity)
        {
            CourseCode = courseCode;
            Title = title;
            Capacity = capacity;
        }

        public override string ToString()
        {
            return $"[{CourseCode}] {Title} (Capacity: {Capacity})";
        }
    }
}
