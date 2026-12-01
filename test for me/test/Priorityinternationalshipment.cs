using System;
using System.Collections.Generic;
using System.Text;

namespace test
{
    public class Priorityinternationalshipment : InternationalShipment
    {
        #region constructor
        public Priorityinternationalshipment(string trackingCode, string description, decimal weight, decimal deliveryFee, DeliveryAddress destination, string destinationCountry, decimal customsFee)
            : base(trackingCode, description, weight, deliveryFee, destination, destinationCountry, customsFee)
        {
        }
        #endregion


        public virtual void GenerateCustomsReport()
        {
            Console.WriteLine($"Customs Report for Priority Shipment - Tracking: {TrackingCode}, Customs Fee: ${CustomsFee}");
        }
    }
}
