using System;
using System.Collections.Generic;
using System.Text;

namespace Task_session3.UniversityPlatform
{
    
        public delegate bool FilterCriteria<T>(T item);

        
        public class Repository<T>
        {
            private List<T> items = new List<T>();

           
            public void Add(T item)
            {
                items.Add(item);
            }

           
            public List<T> GetAll()
            {
                return items;
            }

           
            public List<T> Find(FilterCriteria<T> criteria)
            {
                List<T> result = new List<T>();
                foreach (var item in items)
                {
                    if (criteria(item)) 
                    {
                        result.Add(item);
                    }
                }
                return result;
            }
        }
}
