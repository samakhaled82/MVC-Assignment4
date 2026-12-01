using test.Abstract_classes___interfaces;
using System;
using System.Collections.Generic;
using System.Text;

namespace test
{
    public class ExpressShipment : Shipment,ITrackable, IInsurable
    {
        public decimal extraFee;
        #region prop
        public decimal ExtraFee
        {
            get
            {
                return extraFee;
            }
            set
            {
                if (value>=0)
                {
                    extraFee = value;
                }
            }

        }

        #endregion

        #region abstract prop
        public override decimal EstimatedCost => base.DeliveryFee + (base.Weight * 5m) + ExtraFee;

        #endregion

        #region constructor chaining.
        public ExpressShipment(string trackingCode, string description, decimal weight, decimal deliveryFee, DeliveryAddress destination, decimal extraFee)
            : base(trackingCode, description, weight, deliveryFee, destination)
        {
            ExtraFee = extraFee;
        }


        #endregion



        #region methods overriding
        //public override decimal EstimatedCost
        //{
        //    get
        //    {
        //        return base.EstimatedCost + ExtraFee;
        //    }
        //}



        //public override void PrintShipment()
        //{
        //    Console.WriteLine("Express Shipment\n");
        //    base.PrintShipment();
        //    Console.WriteLine($"{"Extra Fee", -20}: {ExtraFee} EGP");
        //    Console.WriteLine($"{"Estimated cost :",-20}: {EstimatedCost} EGP\n");
        //    Console.WriteLine("Shipment Type: Express");
        //}

        #endregion

        #region abstract methods
        public override void PrintShipment()
        {
            Console.WriteLine($"Express Shipment - Extra Fee: {ExtraFee}, Estimated Cost: {EstimatedCost}");
        }
        #endregion

        #region implemention from interface

        public string GetTrackingStatus()
        {
            return $"●Shipment SH002 is Out for Delivery...";
        }

        public decimal CalculateInsurance()
        {
            return EstimatedCost * 0.08m;
        }


        #endregion

    }
}
