package controllers;

import dao.IDao;
import entities.Category;
import entities.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/products")
public class ProductController {

    @Autowired
    private IDao<Product> productDao;

    @Autowired
    private IDao<Category> categoryDao;

    @GetMapping
    public String listProducts(Model model) {
        List<Product> products = productDao.findAll();
        model.addAttribute("products", products);
        return "products/list";
    }

    @GetMapping("/new")
    public String showCreateForm(Model model) {
        Product product = new Product();
        List<Category> categories = categoryDao.findAll();
        model.addAttribute("product", product);
        model.addAttribute("categories", categories);
        return "products/form";
    }

    @PostMapping("/save")
    public String saveProduct(@ModelAttribute("product") Product product, 
                             @RequestParam("categoryId") int categoryId) {
        Category category = categoryDao.findById(categoryId);
        product.setCategory(category);
        productDao.create(product);
        return "redirect:/products";
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") int id, Model model) {
        Product product = productDao.findById(id);
        List<Category> categories = categoryDao.findAll();
        model.addAttribute("product", product);
        model.addAttribute("categories", categories);
        return "products/form";
    }

    @PostMapping("/update")
    public String updateProduct(@ModelAttribute("product") Product product,
                               @RequestParam("categoryId") int categoryId) {
        Category category = categoryDao.findById(categoryId);
        product.setCategory(category);
        productDao.update(product);
        return "redirect:/products";
    }

    @GetMapping("/delete/{id}")
    public String deleteProduct(@PathVariable("id") int id) {
        Product product = productDao.findById(id);
        productDao.delete(product);
        return "redirect:/products";
    }
}
