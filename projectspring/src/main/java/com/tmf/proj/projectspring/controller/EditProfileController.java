package com.tmf.proj.projectspring.controller;

import java.sql.Connection;
import java.sql.PreparedStatement;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import util.DBConnection;

@Controller
public class EditProfileController {
	
	@GetMapping("/profile")
	public String OpenProfilePage() {
		return "profile";
	}

    @PostMapping("/EditProfileController")
    public String editProfile(
            @RequestParam("email") String email,
            @RequestParam("name") String name,
            @RequestParam("college") String college) {

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "UPDATE users SET name=?, college=? WHERE email=?"
            );

            ps.setString(1, name);
            ps.setString(2, college);
            ps.setString(3, email);

            int rows = ps.executeUpdate();

            ps.close();
            con.close();

            if (rows > 0) {
                return "redirect:/user/profile";
            } else {
                return "redirect:/user/profile?error=true";
            }

        } catch (Exception e) {

            e.printStackTrace();

            return "redirect:/user/profile?error=true";
        }
    }
}