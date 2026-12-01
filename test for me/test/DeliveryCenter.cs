using test.Abstract_classes___interfaces;
using System;
using System.Collections.Generic;
using System.Text;

namespace test
{

    public class DeliveryCenter
    {
        public string centerName;


        public DeliveryCenter()
        {
            shipments = new Shipment[20];
        }

        private Shipment[] shipments;

        public Shipment this[int index]
        {
            get
            {
                if (index >= 0 && index < shipments.Length)
                {
                    return shipments[index];
                }
                return default;
            }
            set
            {
                if (index >= 0 && index < shipments.Length)
                {
                    shipments[index] = value;
                }
            }
        }

        public Shipment this[string trackingCode]
        {
            get
            {
                for (int i = 0; i < shipments.Length; i++)
                {
                    if (shipments[i]?.TrackingCode == trackingCode)
                    {
                        return shipments[i];
                    }
                }
                return default;
            }
            set
            {
                for (int i = 0; i < shipments.Length; i++)
                {
                    if (shipments[i].TrackingCode == trackingCode)
                    {
                        shipments[i] = value;
                        break;
                    }
                }
            }
        }

        public bool AddShipment(Shipment shipment)
        {
            for (int i = 0; i < shipments.Length; i++)
            {

                if (shipments[i] == null)
                {
                    shipments[i] = shipment;
                    Console.WriteLine("Shipment Added Successfully.");
                    return true;
                }
            }
            return false;
        }




        public bool RemoveShipment(string trackingCode)
        {
            for (int i = 0; i < shipments.Length; i++)
                if (shipments[i]?.TrackingCode == trackingCode)
                {
                    shipments[i] = null!;
                    Console.WriteLine("Shipment Removed Successfully.");
                    return true;
                }
            return false;
        }


        //public void PrintAllShipments()
        //{
        //    Console.WriteLine($"Delivery Center : {centerName}");
        //    Console.WriteLine("================================================\n");
        //    for (int i = 0; i < shipments.Length; i++)
        //    {
        //        if (shipments[i] != null)
        //        {

        //            shipments[i].PrintShipment();

        //        }
        //    }       
        //}

        public void PrintAllShipments()
        {
            Console.WriteLine($"Delivery Center : {centerName}");
            Console.WriteLine("=====================================\n");
            foreach (Shipment s in shipments)
            {
                if (s != null)
                {
                    s.PrintShipment();
                }

            }

        }


        #region methods based on interfaces
        public void PrintTrackingStatuses()
        {
            foreach (Shipment shipment in shipments)
            {
                if (shipment is ITrackable trackable)
                {
                    Console.WriteLine(trackable.GetTrackingStatus());
                }
            }
        }



        public void PrintInsurances()
        {
            foreach (Shipment shipment in shipments)
            {
                if (shipment is IInsurable insurable)
                {
                    Console.WriteLine($"Insurance Cost: {insurable.CalculateInsurance()}");
                }
            }
        }

        #endregion
    }
}
