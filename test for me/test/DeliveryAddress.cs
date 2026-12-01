using System;
using System.Collections.Generic;
using System.Security.Cryptography.X509Certificates;
using System.Text;

namespace test
{
   public class DeliveryAddress
    {
        public string city;
        public string street;
        public int BuildingNumber;
        public DeliveryAddress(string city, string street, int BuildingNumber)
        {
            this.city = city;
            this.street = street;
            this.BuildingNumber = BuildingNumber;
        }
        public string GetFullAddress() 
        {
            return $"{city}, {street}, Building #{BuildingNumber}";
        }

        public override string ToString()
        {
            return GetFullAddress();
        }
    }
}
