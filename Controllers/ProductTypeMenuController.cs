using shoppingcart.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace shoppingcart.Controllers
{
    public class ProductTypeMenuController : Controller
    {
        private Demo_DevDBEntities _context = new Demo_DevDBEntities();
      
        public ActionResult Index()
        {
             
            var listofData = _context.ProductTypes.ToList();
            return View(listofData);
        }
        public ActionResult homeproducttype()
        {
            var listofData = _context.ProductTypes.ToList();
            return View(listofData);
        }
        public ActionResult Footercategories()
        {
               var listofData = _context.ProductTypes.ToList();
                return View(listofData);
        }
             
    }
}