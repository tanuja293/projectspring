package com.tmf.proj.projectspring.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tmf.proj.projectspring.entities.Book;
import com.tmf.proj.projectspring.service.BookService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class AddBookController {

    @Autowired
    private BookService bookService;

    @GetMapping("/addBook")
    public String openAddBookPage() {
        return "addBook";
    }

    @PostMapping("/addBook")
    public String addBook(
            @RequestParam("title") String title,
            @RequestParam("author") String author,
            @RequestParam("price") String price,
            @RequestParam("description") String description,
            @RequestParam("cover_url") String coverUrl,
            HttpSession session) {

        String userEmail = (String) session.getAttribute("userEmail");

        if (userEmail == null) {
            return "redirect:/user/login";
        }

        Book book = new Book();

        book.setTitle(title);
        book.setAuthor(author);
        book.setPrice(price);
        book.setDescription(description);
        book.setCoverUrl(coverUrl);
        book.setUserEmail(userEmail);

        bookService.saveBook(book);

        return "redirect:/user/home";
    }
}