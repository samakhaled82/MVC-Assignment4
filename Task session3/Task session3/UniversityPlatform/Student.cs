using System;
using System.Collections.Generic;
using System.Text;

namespace Task_session3
{
    internal class Student
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public double GPA { get; set; }

        public Student(int id, string name, double gpa)
        {
            Id = id;
            Name = name;
            GPA = gpa;
        }

        public override string ToString()
        {
            return $"[ID: {Id}] {Name} - GPA: {GPA}";
        }
    }
}
