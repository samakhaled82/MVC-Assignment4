using test.Abstract_classes___interfaces;
using System;
using System.Collections.Generic;
using System.Text;

namespace test
{
    public class StandardShipment : Shipment,ITrackable, IInsurable
    {
        public static int TotalShipmentsCreated = 0;

        #region abstract prop

        public override decimal EstimatedCost { get => base.DeliveryFee + (base.Weight * 5m);  }



        #endregion

        #region constructor chaining.
        public StandardShipment(string trackingCode, string description, decimal weight, decimal deliveryFee, DeliveryAddress destination)
            : base(trackingCode, description, weight, deliveryFee, destination)
        {

            TotalShipmentsCreated++;
        }

        #endregion


        #region methods overriding
        //public override decimal EstimatedCost
        //{
        //    get
        //    {
        //        return base.EstimatedCost;
        //    }
        //}

        //public override decimal EstimatedCost { set => throw new NotImplementedException(); }

        //public override void PrintShipment()
        //{
        //    Console.WriteLine("Standard Shipment\n");
        //    base.PrintShipment();
        //    Console.WriteLine($"{"Estimated cost :",-20}: {EstimatedCost} EGP\n");

        #endregion


        #region abstract method

        public override void PrintShipment()
        {
            Console.WriteLine($"Standard Shipment - Weight: {Weight}, Delivery Fee: {DeliveryFee}, Estimated Cost: {EstimatedCost},deliveryaddress :{Destination}");
        }

        #endregion



        static StandardShipment()
        {
            TotalShipmentsCreated++;
            Console.WriteLine("Shipment System Initialized");

        }
        public static int GetTotalShipmentsCreated()
        {
            return TotalShipmentsCreated;
        }

        #region implemention from interface

        public string GetTrackingStatus()
        {
            return $"●Shipment SH001 is Ready.."; 
        }

        public decimal CalculateInsurance()
        {
            return EstimatedCost * 0.05m; 
        }

        #endregion
    }
}
