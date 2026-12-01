namespace test
{
    internal class Program
    {
        static void Main(string[] args)
        {


            StandardShipment originalshipment = new StandardShipment("5555", "not good", 10, 30, new DeliveryAddress("cairo", "ahmed zaki", 31));


                                             //copying object
            ////Shipment shipment1 = shipment;
            //shipment.PrintShipment();
            //shipment1.PrintShipment();
            //Console.WriteLine( "afterrrrrrr");
            //shipment1.deliveryFee=55555;
            //shipment.PrintShipment();
            //shipment1.PrintShipment();


             

                                                //shallow copy
            //Shipment copiedShipment = originalshipment.shallowcopy();
            //copiedShipment.weight = 70;
            ////copiedShipment.Destination.city = "Alex";
            //originalshipment.PrintShipment();
            //copiedShipment.PrintShipment();


                                             

                                                //deep copy
            //Shipment copiedShipment = originalshipment.deepcopy();
            //originalshipment.PrintShipment();
            //copiedShipment.PrintShipment();
            //Console.WriteLine("After----------------------------------");
            //copiedShipment.Destination.city = "Alex";
            //originalshipment.PrintShipment();
            //copiedShipment.PrintShipment();
            //Console.WriteLine($"is deliveryaddress same? {ReferenceEquals(originalshipment.Destination, copiedShipment.Destination)}");
            //Console.WriteLine($"is deliveryaddress same? {ReferenceEquals(originalshipment, copiedShipment)}");





            StandardShipment shipment1 = new StandardShipment("5555", "not good", 10, 30, new DeliveryAddress("cairo", "ahmed zaki", 31));
            StandardShipment shipment2 = new StandardShipment("5555", "not good", 10, 30, new DeliveryAddress("cairo", "ahmed zaki", 31));
            StandardShipment shipment3 = new StandardShipment("5555", "not good", 10, 30, new DeliveryAddress("cairo", "ahmed zaki", 31));
            //Console.WriteLine(StandardShipment.GetTotalShipmentsCreated());


            //DeliveryUtilities.PrintSeparator();
            //DeliveryUtilities.PrintSystemTitle();




            Console.WriteLine(ShipmentExtensions.GetSummary(shipment1));
            Console.WriteLine(ShipmentExtensions.IsDelivered(shipment2));

        }
    }
}
