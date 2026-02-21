package com.inventory.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import com.inventory.entity.Admin;
import com.inventory.repository.AdminRepository;

@Controller
public class AdminController {

    @Autowired
    private AdminRepository adminRepository;

    @GetMapping("/loginAdmin")
    public String showAdminLogin() {
        return "loginAdmin"; // JSP file name
    }

    @PostMapping("/loginAdminProcess")
    public ModelAndView loginAdmin(@RequestParam String username,
                                   @RequestParam String password) {

        Admin admin = adminRepository.findByUsernameAndPassword(username, password);

        if (admin != null) {
            ModelAndView mv = new ModelAndView("adminDashboard");
            mv.addObject("admin", admin);
            mv.addObject("message", "Welcome, " + admin.getUsername() + "!");
            return mv;
        } else {
            ModelAndView mv = new ModelAndView("loginAdmin");
            mv.addObject("error", "Invalid Username or Password!");
            return mv;
        }
    }
}
