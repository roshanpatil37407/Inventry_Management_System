package com.inventory.controller;

import com.inventory.entity.User;
import com.inventory.entity.Product;
import com.inventory.repository.ProductRepository;
import com.inventory.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import java.util.List;

@Controller
public class UserController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private ProductRepository productRepository;

    // 🏠 Default route - open index.html (landing page)
    @GetMapping("/")
    public String showHomePage() {
        return "redirect:/index.html";
    }

    // 📝 Show registration form
    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";
    }

    // 💾 Save user and show welcome page
    @PostMapping("/saveUser")
    public ModelAndView saveUser(@ModelAttribute User user) {
        userRepository.save(user);
        ModelAndView mv = new ModelAndView("welcome");
        mv.addObject("user", user);
        return mv;
    }

    // 🔑 Show user login page
    @GetMapping("/loginUser")
    public String showUserLogin() {
        return "loginUser";
    }

    // ✅ Handle user login and show product cards
    @PostMapping("/loginUserProcess")
    public ModelAndView loginUser(@RequestParam String email, @RequestParam String password) {
        User user = userRepository.findByEmailAndPassword(email, password);

        if (user != null) {
            List<Product> products = productRepository.findAll();
            ModelAndView mv = new ModelAndView("userProducts");
            mv.addObject("user", user);
            mv.addObject("products", products);
            return mv;
        } else {
            ModelAndView mv = new ModelAndView("loginUser");
            mv.addObject("error", "Invalid Email or Password!");
            return mv;
        }
    }
}
