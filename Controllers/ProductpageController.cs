using shoppingcart.Data;
using shoppingcart.filter;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace shoppingcart.Controllers
{
    public class ProductpageController : Controller
    {
        private Demo_DevDBEntities db = new Demo_DevDBEntities();

        public ActionResult Index()
        {
            var products = db.Products
                    .Include("ProductType")
                    .OrderBy(p => Guid.NewGuid()) // randomize order
                    .ToList();

            return View(products);
        }
        public ActionResult productwidget()
        {
            var products = db.Products
                   .Include("ProductType")
                   .OrderBy(p => Guid.NewGuid()) // randomize order
                   .Take(4)
                   .ToList();

            return View(products);
        }
        [SessionAuthFilter]
        [HttpGet]
        public ActionResult detail(int id)
        {

            var data = db.Products.Where(x => x.ProductId == id).FirstOrDefault();
          
            return View(data);

        }

        public ActionResult relatedproducts(int id, int proId)
        {


            var products = db.Products
                   .Include("ProductType")
                   .Where(a => a.ProductTypeId == id && a.ProductId != proId)
                   .OrderBy(p => Guid.NewGuid()) // randomize order
                   .ToList();

            return View(products);
        }
        public ActionResult Topselling()
        {


            var products = db.ProductTypes.ToList();
            return View(products);
        }

        public ActionResult List(int id)
        {
            var products = db.Products.Include("ProductType").Where(a => a.ProductTypeId == id).ToList();
            return View(products);
        }
        public ActionResult categoriesdropdown()
        {


            var products = db.ProductTypes.ToList();
            return View(products);
        }


        [SessionAuthFilter]
        [HttpGet]
        public ActionResult Reviews(int id)
        {



            var userreviews = db.Reviews.Where(r => r.ProductId == id).OrderByDescending(r => r.CreatedAt).ToList();

            int totalReviews = userreviews.Count;
            ViewBag.TotalReviews = totalReviews;

            // Average rating (easy way)
            double avgRating = 0;
            if (totalReviews > 0)
            {
                avgRating = Convert.ToDouble(userreviews.Average(r => r.Rating));
            }
            else
            {
                avgRating = 0;
            }
            ViewBag.AvgRating = avgRating;

            // Count ratings (easy way, one by one)
            int oneStar = userreviews.Count(r => r.Rating == 1);
            int twoStar = userreviews.Count(r => r.Rating == 2);
            int threeStar = userreviews.Count(r => r.Rating == 3);
            int fourStar = userreviews.Count(r => r.Rating == 4);
            int fiveStar = userreviews.Count(r => r.Rating == 5);

            ViewBag.OneStar = oneStar;
            ViewBag.TwoStar = twoStar;
            ViewBag.ThreeStar = threeStar;
            ViewBag.FourStar = fourStar;
            ViewBag.FiveStar = fiveStar;

            ViewBag.ProductId = id;

            return PartialView("Reviews", userreviews);
        }
        [SessionAuthFilter]
        [HttpPost]
        public ActionResult Reviews(Review Model)
        {
            
            Model.CreatedAt = DateTime.Now;
            if (Session["UserId"] != null)
            {
                Model.UserId = Convert.ToInt32(Session["UserId"]);
            }
            else
            {
                // If user not logged in, redirect
                return RedirectToAction("Login", "Login");
            }

            // Make sure ProductId is set
            if (Session["ProductId"] != null)
            {
                Model.ProductId = Convert.ToInt32(Session["ProductId"]);
            }

            db.Reviews.Add(Model);
            db.SaveChanges();
            return RedirectToAction("Detail", "Productpage", new { id = Model.ProductId });

        }
        public ActionResult search(int ProductTypeId,string Search)
        {
            var productlist = db.Products.Where(o => o.ProductName.ToLower().Contains(Search.ToLower()) && (o.ProductTypeId == ProductTypeId || ProductTypeId ==0));
            return View(productlist);
        }

            

    }
} 
