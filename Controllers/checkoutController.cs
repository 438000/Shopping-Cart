using shoppingcart.Common;
using shoppingcart.Data;
using shoppingcart.filter;
using System;
using System.Collections.Generic;
using System.Data.Entity.Migrations;
using System.Data.Entity.Migrations.Infrastructure;
using System.Data.Odbc;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace shoppingcart.Controllers
{
    [SessionAuthFilter]
    public class checkoutController : Controller
    {
        private Demo_DevDBEntities _context = new Demo_DevDBEntities();

        public ActionResult Index()
        {

            var cartitem = Session["Cart"] as List<Cart>;
            if (cartitem == null)
            {
                cartitem = new List<Cart>();
            }
            return View(cartitem);
        }

        [HttpGet]
        public ActionResult wishlist()
        {
            var wishlist = _context.Wishlists.ToList();
            return View(wishlist);
        }

        [HttpPost]
        public ActionResult wishlist(Wishlist Model)
        {

            Model.UserId = Convert.ToInt32(Session["UserId"]);

            _context.Wishlists.Add(Model);
            _context.SaveChanges();

            return RedirectToAction("Index", "Home");
        }

        public ActionResult delete(int id)
        {
            var data = _context.Wishlists.FirstOrDefault(x => x.ProductId == id);
            _context.Wishlists.Remove(data);
            _context.SaveChanges();
            return RedirectToAction("wishlist");

        }
        [HttpGet]
        public ActionResult AddtoCart(int id)
        {
            var proModel = _context.Products.FirstOrDefault(o => o.ProductId==id);
            Cart Model = new Cart()
            {
                ProductId = proModel.ProductId,
                ProductName = proModel.ProductName,   
                Price = proModel.Price,               
                Quantity = 1,
                ImageUrl = proModel.ImageUrl,
                UserId = Convert.ToInt32(Session["UserId"]),
                SubTotal = proModel.Price * 1

            };
            var cartitem = Session["Cart"] as List<Cart>;

            if (cartitem == null)
            {
                cartitem = new List<Cart>();
            }
           
                
            

            Model.UserId = Convert.ToInt32(Session["UserId"]);
            if (cartitem.FirstOrDefault(a => a.ProductId == Model.ProductId) == null)
            {
                Model.SubTotal = Model.Quantity * Model.Price;
                cartitem.Add(Model);
                Session["Cart"] = cartitem;
            }

            return RedirectToAction("Detail", "Productpage", new { id = Model.ProductId });

        }
        public ActionResult AddtoCart(Cart Model)
        {
            var cartitem = Session["Cart"] as List<Cart>;
            if (cartitem == null)
            {
                cartitem = new List<Cart>();
            }
            Model.UserId = Convert.ToInt32(Session["UserId"]);
            if (cartitem.FirstOrDefault(a => a.ProductId == Model.ProductId) == null)
            {
                Model.SubTotal = Model.Quantity * Model.Price;
                cartitem.Add(Model);
                Session["Cart"] = cartitem;
            }

            return RedirectToAction("Detail", "Productpage", new { id = Model.ProductId });

        }
        [HttpPost]

        public ActionResult DeleteCart(int id)
        {
            var cartitem = Session["Cart"] as List<Cart>;
            var item = cartitem.FirstOrDefault(x => x.ProductId == id);
            if (item != null)
            {
                cartitem.Remove(item);
                Session["cartitem"] = cartitem;
            }

            return RedirectToAction("Index");
        }

        [HttpGet]
        public ActionResult Checkoutpage()
        {
            var userid = Convert.ToInt32(Session["UserId"]);
            var data = _context.Users.FirstOrDefault(x => x.UserId == userid);
            return View(data);
        }
        [HttpPost]
        public ActionResult Checkoutpage(User Model)
        {


            var data = _context.Users.FirstOrDefault(x => x.UserId == Model.UserId);
            if(data != null)
            {
                data.UserFirstName = Model.UserFirstName;
                data.LastName = Model.LastName;
                data.Address = Model.Address;
                data.City = Model.City;
                data.Country = Model.Country;
                data.ZIPCode = Model.ZIPCode;
                data.Telephone = Model.Telephone;

            }
            _context.Users.AddOrUpdate(data);
            _context.SaveChanges();
            var cartitem = Session["Cart"] as List<Cart>;
            //save order
            Order order = new Order();
            order.OrderDate = DateTime.Now;
            order.UserId = Model.UserId;
            order.TotalAmount = cartitem.Sum(a=>a.SubTotal);
            order.Status = "Pending";
           
            _context.Orders.Add(order);
            _context.SaveChanges();
            //save order details
            foreach (var item in cartitem)
            {
                OrderItem ordItem = new OrderItem();
                ordItem.ProductId = item.ProductId;
                ordItem.Quantity = item.Quantity;
                ordItem.Price = item.Price;
                ordItem.OrderId = order.OrderId;
                _context.OrderItems.Add(ordItem);
                _context.SaveChanges();
            }
            TempData["OrderId"] = order.OrderId;
            return RedirectToAction("Thanks");

        }
        public ActionResult Thanks()
        {
            var orderId = ViewBag.OrderId;
            return View();
        }
    }
}