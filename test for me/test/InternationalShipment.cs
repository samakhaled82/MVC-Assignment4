using test.Abstract_classes___interfaces;
using System;
using System.Collections.Generic;
using System.Text;

namespace test
{
    public class InternationalShipment : Shipment,ITrackable, IInsurable
    {
        private string destinationCountry;
        private decimal customsFee;

        #region prop
        public string DestinationCountry
        {
            get
            {
                return destinationCountry;
            }
            set
            {
                if (destinationCountry != value)
                {
                    destinationCountry = value;
                }
            }


        }


        public decimal CustomsFee
        {
            get
            {
                return customsFee;
            }
            set
            {
                if ( customsFee>=0 )
                {
                    customsFee = value;
                }
            }
        }

        #endregion

        #region abstract prop
        public override decimal EstimatedCost => CustomsFee;
        #endregion

        #region constructor
        public InternationalShipment(string trackingCode, string description, decimal weight, decimal deliveryFee, DeliveryAddress destination, string destinationCountry,decimal customsFee)
            : base(trackingCode, description, weight, deliveryFee, destination)
        {
            DestinationCountry = destinationCountry;
            CustomsFee = customsFee;
        }


        #endregion

        #region  methods overriding

        //public override decimal EstimatedCost
        //{
        //    get
        //    {
        //        return base.EstimatedCost + CustomsFee;
        //    }
        //}




        //public override void PrintShipment()
        //{
        //    Console.WriteLine("International Shipment\n");
        //    base.PrintShipment();
        //    Console.WriteLine($"{"Estimated cost :",-20}: {EstimatedCost} EGP");
        //    Console.WriteLine($"{"Destination Country",-20}: {DestinationCountry}");
        //    Console.WriteLine($"{"Customs Fee",-20}: {CustomsFee} EGP\n");
        //    Console.WriteLine("Shipment Type: International");
        //}
        #endregion


        #region absract methods
        public override void PrintShipment()
        {
 
            Console.WriteLine($"Destination Country: {destinationCountry}, Customs Fee: {customsFee}");
        }
        #endregion


        #region implemention from interface

        public string GetTrackingStatus()
        {
            return $"●Shipment SH003 has been Delivered...";
        }


        public decimal CalculateInsurance()
        {
            return EstimatedCost * 0.12m;
        }

        #endregion

    }
}