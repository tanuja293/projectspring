package com.tmf.proj.projectspring.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tmf.proj.projectspring.entities.User;
import com.tmf.proj.projectspring.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class LoginController {

    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public String openLogin() {
        return "login";
    }

    @PostMapping("/login")
    public String validateLogin(
            HttpSession session,
            @RequestParam("email") String userEmail,
            @RequestParam("password") String userPassword) {

        User user = userService.login(userEmail, userPassword);

        if (user != null) {

            session.setAttribute("userEmail", user.getEmail());
            session.setAttribute("username", user.getName());

            return "redirect:/user/home";
        }

        return "redirect:/user/login?error=true";
    }
}