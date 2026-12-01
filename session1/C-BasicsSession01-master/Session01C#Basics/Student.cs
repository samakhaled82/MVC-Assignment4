using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Session01C_Basics
{
    // A simple Class used across The Naming And Reference Types Examples
    internal class Student
    {
        public string FullName { get; set; }
         public void  PrintInfo()
        {
            Console.WriteLine($"Student:{FullName}");
        }
    }
}
