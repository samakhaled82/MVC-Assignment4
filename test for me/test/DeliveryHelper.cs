using System;
using System.Collections.Generic;
using System.Text;

namespace test
{
    public static class DeliveryHelper 
    {
    
        public static void PrintShipmentDetails(Shipment shipment)
        {
            if (shipment != null)
            {
                shipment.PrintShipment();
                Console.WriteLine($"{shipment.GetType().Name} Printed Successfully.\n");
            }
        }
        
    }
}
