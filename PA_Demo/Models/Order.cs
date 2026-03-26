using System;

namespace PA_Demo.Models
{
    public class Order
    {
        public int Id { get; set; }
        public string Article { get; set; }
        public string Status { get; set; }
        public string PickupAddress { get; set; }
        public DateTime OrderDate { get; set; }
        public DateTime? DeliveryDate { get; set; }
        public int UserId { get; set; }
        public virtual User User { get; set; }
    }
}