package com.myapp.bookstore.repository;
import org.springframework.data.jpa.repository.JpaRepository;
import com.myapp.bookstore.model.Book;

public interface BookRepository extends JpaRepository<Book, Integer> {
}
