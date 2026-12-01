using System.Collections;

namespace test4
{
    internal class Program
    {
        static void Main(string[] args)
        {

            // Queue<string>docQueue = new Queue<string>();
            // docQueue.Enqueue("Report.pdf");
            // docQueue.Enqueue("Invoice.pdf");
            // docQueue.Enqueue("Letter.docx");
            // docQueue.Enqueue("Resume.pdf");
            // docQueue.Enqueue("Photo.jpg");
            // //Console.WriteLine($"count: {docQueue.Count}");
            // //Classhelper.PrintQueue("Document Queue", docQueue);

            // //Console.WriteLine($"top element :{docQueue.Peek()}");
            // //Console.WriteLine($"count: {docQueue.Count}");

            // docQueue.Dequeue();
            // docQueue.Dequeue();
            // docQueue.Dequeue();
            // docQueue.Dequeue();
            // docQueue.Dequeue();

            // //Classhelper.PrintQueue("After Dequeue", docQueue);

            // bool isDequed = docQueue.TryDequeue(out string? front);

            //Console.WriteLine(isDequed);
            //Console.WriteLine(front??"NULL");




            Stack<string> URLsstack = new Stack<string>();
            URLsstack.Push("google.com");
            URLsstack.Push("github.com");
            URLsstack.Push("stackoverflow.com");
            URLsstack.Push("youtube.com");
            URLsstack.Push("claude.ai");
            //Console.WriteLine($"top element :{URLsstack.Peek()}");
            URLsstack.Pop();
            URLsstack.Pop();
            URLsstack.Pop();
            URLsstack.Pop();
            URLsstack.Pop();
            //URLsstack.Pop();
            //Classhelper.PrintStack("After  pop", URLsstack);

            bool ispopped = URLsstack.TryPop(out string? top);
            Console.WriteLine(ispopped);
            Console.WriteLine(top??"NULL");





        }


    }
}
