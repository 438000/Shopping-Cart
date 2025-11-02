using shoppingcart.Data;
using shoppingcart.filter;
using System;
using System.Collections.Generic;
using System.Data.Entity.Migrations;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace shoppingcart.Areas.Admin.Controllers
{
    [SessionAuthFilter]
    public class ImageSliderController : Controller
    {
        Demo_DevDBEntities _context = new Demo_DevDBEntities();
        // GET: Admin/ImageSlider
        public ActionResult Index()
        {
            var listofData = _context.CarouselImages.ToList(); 
            return View(listofData);
        }

        [HttpGet]
        public ActionResult Create()
        {
            return View();
        }

        [HttpPost]
        public ActionResult Create(CarouselImage model,HttpPostedFileBase img)
        {
            // image upload
            if (img != null && img.ContentLength > 0)
            {
                //name
                string fileName = Path.GetFileName(img.FileName);
                //url
                string filePath = Server.MapPath("~/uploads/products/");
                //filepath exists
                if (!Directory.Exists(filePath))
                {

                    Directory.CreateDirectory(filePath);
                }
                //create full path
                string fullPath = Path.Combine(filePath, fileName);
                //image save 
                img.SaveAs(fullPath);
                //image save in db
                model.ImageUrl = "/uploads/products/"+fileName;
            }
            
           
            _context.CarouselImages.Add(model);
            _context.SaveChanges();
            ViewBag.Message = "Data Inserted Successfully";
            return View();
        }
        [HttpGet]
        public ActionResult Edit(int id)
        {
            var data = _context.CarouselImages.FirstOrDefault(x => x.CarouselId == id);
            return View(data);
        }
        [HttpPost]
        public ActionResult Edit(CarouselImage Model, HttpPostedFileBase img)
        {

            if (img != null && img.ContentLength > 0)
            {
                //name
                string fileName = Path.GetFileName(img.FileName);
                //url
                string filePath = Server.MapPath("~/uploads/products/");
                //filepath exists
                if (!Directory.Exists(filePath))
                {

                    Directory.CreateDirectory(filePath);
                }
                //create full path
                string fullPath = Path.Combine(filePath, fileName);
                //image save 
                img.SaveAs(fullPath);
                //image save in db
                Model.ImageUrl = "/uploads/products/" + fileName;
            }



            _context.CarouselImages.AddOrUpdate(Model);
            _context.SaveChanges();
            return RedirectToAction("index");
        }

        public ActionResult Delete(int id)
        {
            var data = _context.CarouselImages.FirstOrDefault(x => x.CarouselId == id);
            _context.CarouselImages.Remove(data);
            _context.SaveChanges();
            ViewBag.Messsage = "Record Delete Successfully";
            return RedirectToAction("index");
        }


    }
}