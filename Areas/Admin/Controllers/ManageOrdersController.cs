using shoppingcart.Data;
using shoppingcart.filter;
using System;
using System.Collections.Generic;
using System.Data.Entity.Migrations;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace shoppingcart.Areas.Admin.Controllers
{
    [SessionAuthFilter]
    public class ManageOrdersController : Controller
    {
        Demo_DevDBEntities _context = new Demo_DevDBEntities(); 

        public ActionResult Index()
        {
            int userTypeId = Convert.ToInt32(Session["UserTypeId"]);
            int UserId = Convert.ToInt32(Session["UserId"]);
            List<Order> orders = new List<Order>();
            if (userTypeId != 3)
            {
                orders = _context.Orders.ToList();
            }
            else
            {
                orders = _context.Orders.Where(a=>a.UserId == UserId).ToList();
            }
           
            return View(orders);
        }

       
        public ActionResult Delete(int id)
        {
            var data = _context.Orders.FirstOrDefault(x => x.OrderId == id);
            var orderItems = _context.OrderItems.Where(a => a.OrderId == id);
            foreach (var item in orderItems)
            {
                _context.OrderItems.Remove(item);
            }
            _context.Orders.Remove(data);
            _context.SaveChanges();
            ViewBag.Messsage = "Record Delete Successfully";
            return RedirectToAction("index");
        }

        public ActionResult OrderInvoice(int id)
        {
            var order = _context.Orders.FirstOrDefault(o => o.OrderId == id);
            
            return View(order);
        }
        public ActionResult Status(int id,string Status)
        {
            var data = _context.Orders.FirstOrDefault(x => x.OrderId == id);
           data.Status = Status;
            _context.Orders.AddOrUpdate(data);
            _context.SaveChanges();
            ViewBag.Messsage = "Record Updated Successfully";
            return RedirectToAction("index");
        }

    }
}
