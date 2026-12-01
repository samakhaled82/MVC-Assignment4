using System;
using System.Collections.Generic;
using System.Text;

namespace test
{
    static public class ShipmentExtensions
    {
        public static string GetSummary(this Shipment shipment)
        {
            string shipmentType = shipment.GetType().Name.Replace("Shipment", "");
            string status = "In Transit";
            return $"{shipment.TrackingCode} | {shipmentType} | {shipment.Weight} KG | {status}";
        }



        public static bool IsDelivered(this Shipment shipment)
        {
            return shipment.IsDelivered();
        }
    }
}
