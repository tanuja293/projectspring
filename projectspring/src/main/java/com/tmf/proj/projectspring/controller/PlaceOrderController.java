package com.tmf.proj.projectspring.controller;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import util.DBConnection;

@Controller
public class PlaceOrderController {

    @PostMapping("/PlaceOrderController")
    public String placeOrder(
            @RequestParam("name") String name,
            @RequestParam("address") String address,
            @RequestParam("phone") String phone,
            @RequestParam("paymentMethod") String payment,
            HttpSession session) {

        String email =
                (String) session.getAttribute("userEmail");

        // CHECK LOGIN
        if (email == null) {
            return "redirect:/login";
        }

        try {

            Connection con = DBConnection.getConnection();

            // =========================
            // STEP 1 : INSERT ORDER
            // =========================

            String orderSql =
                    "INSERT INTO orders " +
                    "(user_email, name, address, phone, payment_method, status) " +
                    "VALUES(?,?,?,?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(
                            orderSql,
                            Statement.RETURN_GENERATED_KEYS);

            ps.setString(1, email);
            ps.setString(2, name);
            ps.setString(3, address);
            ps.setString(4, phone);
            ps.setString(5, payment);
            ps.setString(6, "PLACED");

            ps.executeUpdate();

            // =========================
            // STEP 2 : GET ORDER ID
            // =========================

            ResultSet rs = ps.getGeneratedKeys();

            int orderId = -1;

            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            rs.close();
            ps.close();

            // =========================
            // STEP 3 : FETCH CART ITEMS
            // =========================

            PreparedStatement cartPs =
                    con.prepareStatement(
                            "SELECT * FROM cart WHERE user_email=?");

            cartPs.setString(1, email);

            ResultSet cartRs =
                    cartPs.executeQuery();

            String itemSql =
                    "INSERT INTO order_items " +
                    "(order_id, book_id, quantity, price) " +
                    "VALUES(?,?,?,?)";

            PreparedStatement itemPs =
                    con.prepareStatement(itemSql);

            while (cartRs.next()) {

                int bookId =
                        cartRs.getInt("book_id");

                int qty =
                        cartRs.getInt("quantity");

                // FETCH BOOK PRICE

                PreparedStatement bookPs =
                        con.prepareStatement(
                                "SELECT price FROM books WHERE id=?");

                bookPs.setInt(1, bookId);

                ResultSet bookRs =
                        bookPs.executeQuery();

                double price = 0;

                if (bookRs.next()) {
                    price =
                            bookRs.getDouble("price");
                }

                itemPs.setInt(1, orderId);
                itemPs.setInt(2, bookId);
                itemPs.setInt(3, qty);
                itemPs.setDouble(4, price);

                itemPs.addBatch();

                bookRs.close();
                bookPs.close();
            }

            itemPs.executeBatch();

            itemPs.close();
            cartRs.close();
            cartPs.close();

            // =========================
            // STEP 4 : CLEAR CART
            // =========================

            PreparedStatement clearPs =
                    con.prepareStatement(
                            "DELETE FROM cart WHERE user_email=?");

            clearPs.setString(1, email);

            clearPs.executeUpdate();

            clearPs.close();
            con.close();

            // =========================
            // SUCCESS
            // =========================

            return "redirect:/orderSuccess";

        } catch (Exception e) {

            e.printStackTrace();

            return "redirect:/checkout?error=true";
        }
    }
}