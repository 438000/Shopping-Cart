using shoppingcart.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace shoppingcart.Controllers
{
    public class InformationController : Controller
    {
        private Demo_DevDBEntities db = new Demo_DevDBEntities();

        public ActionResult AboutUs()
        {
            return View();
        }
        [HttpGet]
        public ActionResult ContactUs()
        {
            var model = new ContactU();
            return View(model);
        }

        [HttpPost]
     
        public ActionResult ContactUs(ContactU Model)
        {

            if (ModelState.IsValid)
            {
                db.ContactUs.Add(Model);
                db.SaveChanges();
                return RedirectToAction("ContactUs");
            }
            return View(Model);
        }

        public ActionResult PrivacyPolicy()
        {
            return View();
        }
        public ActionResult OrdersandReturns()
        {
            return View();
        }
        public ActionResult TermsandConditions()
        {
            return View();
        }
        public ActionResult Help()
        {
            return View();
        }
        [HttpGet]
        public ActionResult TrackOrder()
        {
         
            return View();
        }
        [HttpPost]
        public ActionResult TrackOrder(int id)
        {
            // Find order in DB
            var order = db.Orders.FirstOrDefault(o => o.OrderId == id);
            if (order != null)
            {
                ViewBag.Status = $"Your order #{order.OrderId} is currently '{order.Status}'.";
            }
            else
            {
                ViewBag.Status = "No order found. Please check your Order ID and Email.";
            }

            return View(order);
        }

        [HttpGet]
        public ActionResult Subscriber()
        {
            var model = new Subscriber();
            return View(model);
        }

        [HttpPost]

        public ActionResult Subscriber(Subscriber Model)
        {

           
                db.Subscribers.Add(Model);
                db.SaveChanges();
              
            return RedirectToAction("Index","Home");
        }
    }
}