package com.tmf.proj.projectspring.rest.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.tmf.proj.projectspring.entities.User;
import com.tmf.proj.projectspring.service.UserService;

import jakarta.servlet.http.HttpSession;

@RestController
@RequestMapping("/api/v1")
public class LoginRestController {

	@Autowired
    private UserService userService;
	
	@PostMapping("/login")
    public User validateLogin(
            HttpSession session,
            @RequestParam("email") String userEmail,
            @RequestParam("password") String userPassword) {

        User user = userService.login(userEmail, userPassword);

        if (user != null) {
        	
            session.setAttribute("userEmail", user.getEmail());
            session.setAttribute("username", user.getName());

            return user;
            //return "redirect:/user/home";
        }
        return null;
        //return "redirect:/user/login?error=true";
    }
}
