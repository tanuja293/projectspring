package com.tmf.proj.projectspring.controller;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import util.DBConnection;

@Controller
@RequestMapping("/user")
public class CartController{
	@GetMapping("/cart")
	public String OpenCartPage() {
		return "cart";
	}
	
	@GetMapping("/AddToCartController")
    public String addToCart(
            @RequestParam("id") int bookId,
            HttpSession session,
            HttpServletRequest request) {
        System.out.println("🔥 ADD TO CART HIT");
        String userEmail =
                (String) session.getAttribute("userEmail");
        if (userEmail == null) {
            return "redirect:/user/login";
        }
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement checkPs =
                    con.prepareStatement(
                            "SELECT * FROM cart WHERE user_email=? AND book_id=?");

            checkPs.setString(1, userEmail);
            checkPs.setInt(2, bookId);
            ResultSet rs = checkPs.executeQuery();
            if (rs.next()) {

                PreparedStatement updatePs =
                        con.prepareStatement(
                                "UPDATE cart SET quantity = quantity + 1 WHERE user_email=? AND book_id=?");
                updatePs.setString(1, userEmail);
                updatePs.setInt(2, bookId);
                updatePs.executeUpdate();
                updatePs.close();
                System.out.println("✅ Quantity Updated");
            } else {
                PreparedStatement insertPs =
                        con.prepareStatement(
                                "INSERT INTO cart(user_email, book_id, quantity) VALUES(?,?,?)");
                insertPs.setString(1, userEmail);
                insertPs.setInt(2, bookId);
                insertPs.setInt(3, 1);
                insertPs.executeUpdate();
                insertPs.close();
                System.out.println("🛒 New Item Added To Cart");
            }
            rs.close();
            checkPs.close();
            con.close();
            return "redirect:/user/home?added=true";
        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/user/home?error=true";
        }
    }
}