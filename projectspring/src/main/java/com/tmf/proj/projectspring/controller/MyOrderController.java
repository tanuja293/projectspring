package com.tmf.proj.projectspring.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/user")
public class MyOrderController{
	@GetMapping("/myOrders")
	public String OpenMyordersPage() {
		return "myOrders";
	}
}