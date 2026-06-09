package com.tmf.proj.projectspring.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.tmf.proj.projectspring.entities.Book;

public interface BookRepository extends JpaRepository<Book, Integer> {

}