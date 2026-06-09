package com.tmf.proj.projectspring.controller;

import java.sql.Connection;
import java.sql.PreparedStatement;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import util.DBConnection;

@Controller
public class RegisterController {

    @PostMapping("/RegisterController")
    public String register(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("password") String password) {

        try {

            Connection con = DBConnection.getConnection();

            String query =
                    "INSERT INTO users(name, email, password) VALUES (?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            int row = ps.executeUpdate();

            ps.close();
            con.close();

            if (row > 0) {

                System.out.println("User Registered Successfully!");

                return "redirect:/login";
            }

            return "redirect:/register?error=true";

        } catch (Exception e) {

            e.printStackTrace();

            return "redirect:/register?error=true";
        }
    }
}