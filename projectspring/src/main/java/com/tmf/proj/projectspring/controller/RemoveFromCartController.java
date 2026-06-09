package com.tmf.proj.projectspring.controller;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import util.DBConnection;

@Controller
@RequestMapping("/user")
public class RemoveFromCartController {

    @GetMapping("/RemoveFromCartController")
    public String removeFromCart(
            @RequestParam("id") int bookId,
            HttpSession session) {

        String userEmail =
                (String) session.getAttribute("userEmail");

        // Check Login
        if (userEmail == null) {
            return "redirect:/user/login";
        }

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement checkPs =
                    con.prepareStatement(
                            "SELECT quantity FROM cart WHERE user_email=? AND book_id=?");

            checkPs.setString(1, userEmail);
            checkPs.setInt(2, bookId);

            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {

                int qty = rs.getInt("quantity");

                if (qty > 1) {

                    PreparedStatement updatePs =
                            con.prepareStatement(
                                    "UPDATE cart SET quantity = quantity - 1 WHERE user_email=? AND book_id=?");

                    updatePs.setString(1, userEmail);
                    updatePs.setInt(2, bookId);

                    updatePs.executeUpdate();
                    updatePs.close();

                    System.out.println("➖ Quantity Decreased");

                } else {

                    PreparedStatement deletePs =
                            con.prepareStatement(
                                    "DELETE FROM cart WHERE user_email=? AND book_id=?");

                    deletePs.setString(1, userEmail);
                    deletePs.setInt(2, bookId);

                    deletePs.executeUpdate();
                    deletePs.close();

                    System.out.println("🗑 Item Removed From Cart");
                }
            }

            rs.close();
            checkPs.close();
            con.close();

            return "redirect:/user/cart?removed=true";

        } catch (Exception e) {

            e.printStackTrace();

            return "redirect:/user/cart?error=true";
        }
    }
}