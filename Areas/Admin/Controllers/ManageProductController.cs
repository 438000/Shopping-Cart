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
    public class ManageProductController : Controller
    {
        private Demo_DevDBEntities _context = new Demo_DevDBEntities();

        public ActionResult Index()
        {
            var listofData = _context.Products.ToList();
            return View(listofData);
        }
        [HttpGet]
        public ActionResult Create()
        {

            //gets all the product types from the database
            var proType = _context.ProductTypes.ToList();
            //saves its value from viewbag
            ViewBag.ProductTypeList = proType;
            return View();
        }

      
       

        [HttpPost]
        public ActionResult Create(Product model, HttpPostedFileBase img1, HttpPostedFileBase img2, HttpPostedFileBase img3, HttpPostedFileBase img4)
        {
            try
            {
                model.CreatedAt = DateTime.Now;
                string folderPath = Server.MapPath("~/uploads/products/");
                if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                if (img1 != null && img1.ContentLength > 0)
                {
                    string fileName = Path.GetFileName(img1.FileName);
                    string fullPath = Path.Combine(folderPath, fileName);
                    img1.SaveAs(fullPath);
                    model.ImageUrl = "/uploads/products/" + fileName;
                }
                if (img2 != null && img2.ContentLength > 0)
                {
                    string fileName = Path.GetFileName(img2.FileName);
                    string fullPath = Path.Combine(folderPath, fileName);
                    img2.SaveAs(fullPath);
                    model.ImageUrl2 = "/uploads/products/" + fileName;
                }
                if (img3 != null && img3.ContentLength > 0)
                {
                    string fileName = Path.GetFileName(img3.FileName);
                    string fullPath = Path.Combine(folderPath, fileName);
                    img3.SaveAs(fullPath);
                    model.ImageUrl3 = "/uploads/products/" + fileName;
                }
                if (img4 != null && img4.ContentLength > 0)
                {
                    string fileName = Path.GetFileName(img4.FileName);
                    string fullPath = Path.Combine(folderPath, fileName);
                    img4.SaveAs(fullPath);
                    model.ImageUrl4 = "/uploads/products/" + fileName;
                }

                _context.Products.Add(model);
                _context.SaveChanges();

                ViewBag.Message = "Data Inserted Successfully";
            }
            catch (Exception ex)
            {
                ViewBag.Message = "Error: " + ex.Message;
            }

            ViewBag.ProductTypeList = _context.ProductTypes.ToList();
            return RedirectToAction("Index");
        }


        [HttpGet]
        public ActionResult Edit(int id)
        {


            var data = _context.Products.Where(x => x.ProductId == id).FirstOrDefault();
            ViewBag.ProductTypeList = _context.ProductTypes.ToList();
            return View(data);
        }
       
        [HttpPost]
        public ActionResult Edit(Product model, HttpPostedFileBase img1, HttpPostedFileBase img2, HttpPostedFileBase img3, HttpPostedFileBase img4)
        {
            string folderPath = Server.MapPath("~/uploads/products/");
            if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

            if (img1 != null && img1.ContentLength > 0)
            {
                string fileName = Path.GetFileName(img1.FileName);
                string fullPath = Path.Combine(folderPath, fileName);
                img1.SaveAs(fullPath);
                model.ImageUrl = "/uploads/products/" + fileName;
            }
            if (img2 != null && img2.ContentLength > 0)
            {
                string fileName = Path.GetFileName(img2.FileName);
                string fullPath = Path.Combine(folderPath, fileName);
                img2.SaveAs(fullPath);
                model.ImageUrl2 = "/uploads/products/" + fileName;
            }
            if (img3 != null && img3.ContentLength > 0)
            {
                string fileName = Path.GetFileName(img3.FileName);
                string fullPath = Path.Combine(folderPath, fileName);
                img3.SaveAs(fullPath);
                model.ImageUrl3 = "/uploads/products/" + fileName;
            }
            if (img4 != null && img4.ContentLength > 0)
            {
                string fileName = Path.GetFileName(img4.FileName);
                string fullPath = Path.Combine(folderPath, fileName);
                img4.SaveAs(fullPath);
                model.ImageUrl4 = "/uploads/products/" + fileName;
            }

            _context.Products.AddOrUpdate(model);
            _context.SaveChanges();

            return RedirectToAction("Index");
        }

        public ActionResult Delete(int id)
        {
            var data = _context.Products.FirstOrDefault(x => x.ProductId == id);
            _context.Products.Remove(data);
            _context.SaveChanges();
            ViewBag.Messsage = "Record Delete Successfully";
            return RedirectToAction("index");
        }




    }
}