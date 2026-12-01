using System;
using System.Collections.Generic;
using System.Text;

namespace test4
{
    internal class Classhelper
    {

        public static void PrintQueue<T>(string queueName, Queue<T> myQueue)
        {
            if (!string.IsNullOrEmpty(queueName) && myQueue is not null && myQueue.Count > 0)
            {
                Console.WriteLine(queueName);

                foreach (T item in myQueue)
                    Console.WriteLine(item);
            }

        }






        public static void PrintStack<T>(string stackName, Stack<T> myStack)
        {
            if (!string.IsNullOrEmpty(stackName) && myStack is not null && myStack.Count > 0)
            {
                Console.WriteLine(stackName);

                foreach (T item in myStack)
                    Console.WriteLine(item);
            }
        }




    }


}
