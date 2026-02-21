package com.inventory.controller;

import com.inventory.entity.Product;
import com.inventory.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/products")
public class ProductController {

    @Autowired
    private ProductRepository productRepository;

    // ✅ Show all products
    @GetMapping
    public String viewProducts(Model model) {
        model.addAttribute("products", productRepository.findAll());
        model.addAttribute("keyword", ""); // Empty search box by default
        return "listProducts";
    }

    // ✅ Search products by keyword
    @GetMapping("/search")
    public String searchProducts(@RequestParam("keyword") String keyword, Model model) {
        List<Product> result = productRepository.searchByKeyword(keyword);

        model.addAttribute("products", result);
        model.addAttribute("keyword", keyword); // Keep search term visible

        // ✅ Show "no results" message if list is empty
        if (result.isEmpty()) {
            model.addAttribute("noResults", true);
        } else {
            model.addAttribute("noResults", false);
        }

        return "listProducts";
    }

    // ✅ Show add form
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("product", new Product());
        return "addProduct";
    }

    // ✅ Save product (add or update)
    @PostMapping("/save")
    public String saveProduct(@ModelAttribute("product") Product product) {
        productRepository.save(product);
        return "redirect:/admin/products";
    }

    // ✅ Show edit form
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model) {
        Product product = productRepository.findById(id).orElse(null);
        model.addAttribute("product", product);
        return "editProduct";
    }

    // ✅ Update product
    @PostMapping("/update")
    public String updateProduct(@ModelAttribute Product product) {
        productRepository.save(product);
        return "redirect:/admin/products";
    }

    // ✅ Delete product
    @GetMapping("/delete/{id}")
    public String deleteProduct(@PathVariable Long id) {
        productRepository.deleteById(id);
        return "redirect:/admin/products?deleted=true";
    }
}
