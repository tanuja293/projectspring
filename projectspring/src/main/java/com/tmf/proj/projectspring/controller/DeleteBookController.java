package com.tmf.proj.projectspring.controller;

import java.sql.Connection;
import java.sql.PreparedStatement;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import util.DBConnection;

@Controller
public class DeleteBookController {

    @PostMapping("/DeleteBookController")
    public String deleteBook(
            @RequestParam("bookId") int bookId,
            HttpSession session) {

        try {

            String email =
                    (String) session.getAttribute("userEmail");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM books WHERE id=? AND user_email=?"
            );

            ps.setInt(1, bookId);
            ps.setString(2, email);

            ps.executeUpdate();

            ps.close();
            con.close();

            return "redirect:/profile";

        } catch (Exception e) {

            e.printStackTrace();

            return "redirect:/profile?error=true";
        }
    }
}