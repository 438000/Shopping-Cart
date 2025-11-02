using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace shoppingcart.Common
{
    public class Cart
    {
        public int ProductId { get; set; }
        public string ProductName { get; set; }
        public decimal Price { get; set; }
        public decimal SubTotal { get; set; }

        public int Quantity { get; set; }

        public int UserId { get; set; }
        public string ImageUrl { get; set; }
    }
}