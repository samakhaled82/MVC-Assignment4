using System;
using System.Collections.Generic;
using System.Text;

namespace test
{
    public abstract class Shipment
    {
        public string trackingCode;
        public string description;
        public decimal weight;
        public decimal deliveryFee;

        //public static int TotalShipmentsCreated=0;
        public DeliveryAddress Destination { get; set; }

        #region abstract property
        public abstract decimal EstimatedCost { get; }

        #endregion

        // static Shipment()
        //{
        //    TotalShipmentsCreated = 0;
        //    Console.WriteLine("Shipment System Initialized");

        //}

        //public static int GetTotalShipmentsCreated()
        //{
        //    return TotalShipmentsCreated;
        //}


        public string TrackingCode
        {
            get { return trackingCode; }
            private set
            {
                if (!string.IsNullOrEmpty(value))
                    trackingCode = value;
            }
        }
        public string Description
        {
            get { return description; }
            set
            {
                if (!string.IsNullOrEmpty(value))
                    description = value;
            }
        }
        public decimal Weight
        {
            get { return weight; }
            set
            {
                if (value > 0)
                    weight = value;
            }
        }



        public decimal DeliveryFee
        {
            get { return deliveryFee; }
            private set
            {
                if (value > 0)
                    deliveryFee = value;
            }
        }
        //public virtual decimal EstimatedCost
        //{
        //    get
        //    {
        //        return DeliveryFee + ((decimal)Weight * 5m);
        //    }
        //}




        public Shipment(string trackingCode)
        {
            TrackingCode = trackingCode;
            Description = "Unknown";
            Weight = 1;
            DeliveryFee = 50;
            Destination = new DeliveryAddress("Default", "Default", 0);
        }
        public Shipment(string trackingCode, string description, decimal weight, decimal deliveryFee, DeliveryAddress destination)
        {
            TrackingCode = trackingCode;
            Description = description;
            Weight = weight;
            DeliveryFee = deliveryFee;
            Destination = destination;
        }
        public void UpdateDeliveryFee(decimal newFee)
        {
            if (newFee > 0)
                deliveryFee = newFee;
        }



        #region Method Overloading
        public decimal UpdateWeight(decimal newWeight)
        {
            Console.WriteLine("Updating Weight...");
            Console.WriteLine($"{"Original Weight",-20}: {Weight} KG");
            if (newWeight > 0)
            {
                Weight = newWeight;
                Console.WriteLine($"{"Updated Weight",-20}: {Weight} KG\n");
            }
            return Weight;
        }


        public decimal UpdateWeight(decimal newWeight, decimal extraPackingWeight)
        {
            if (newWeight + extraPackingWeight > 0)
            {
                Weight = newWeight + extraPackingWeight;
                Console.WriteLine($"{"Updated Weight After Packing",-28}: {Weight} KG\n");
            }
            return Weight;
        }
        #endregion

        #region Abstract Method
        public abstract void PrintShipment();

        #endregion

        #region copying value
        public  Shipment CopyShipment()
        {
            return (this as Shipment);
        }
        #endregion

        #region shallow copy
        public Shipment shallowcopy()
        {
            return (Shipment) MemberwiseClone();
        }
        #endregion

        #region deep copy
        public Shipment deepcopy()
        {
            Shipment copy = (Shipment)MemberwiseClone();
            copy.Destination = new DeliveryAddress(
                this.Destination.city,
                this.Destination.street,
                this.Destination.BuildingNumber
            );
            return copy;
        }
        #endregion

        //public virtual void PrintShipment()
        //{
        //    Console.WriteLine($"{"Tracking Code",-22}: {TrackingCode}");
        //    Console.WriteLine($"{"Description",-22}: {Description}");
        //    Console.WriteLine($"{"Weight",-22}: {Weight} KG");
        //    Console.WriteLine($"{"Delivery Fee",-22}: {DeliveryFee} EGP");
        //}

    }
}
