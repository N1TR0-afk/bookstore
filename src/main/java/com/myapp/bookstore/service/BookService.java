package com.myapp.bookstore.service;

import com.myapp.bookstore.model.Book;
import com.myapp.bookstore.repository.BookRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BookService {

    private final BookRepository repo;

    public BookService(BookRepository repo) {
        this.repo = repo;
    }

    public List<Book> getAll() {
        return repo.findAll();
    }

    public Book getById(Integer id) {
        return repo.findById(id)
                .orElseThrow(() -> new RuntimeException("Book not found"));
    }

    public Book create(Book book) {
        if (book.getTitle() == null || book.getTitle().isBlank()) {
            throw new IllegalArgumentException("Title required");
        }
        return repo.save(book);
    }

    public Book update(Integer id, Book data) {
        Book existing = getById(id);
        existing.setTitle(data.getTitle());
        existing.setAuthor(data.getAuthor());
        existing.setCategory(data.getCategory());
        existing.setPublished_date(data.getPublished_date());
        existing.setIsbn(data.getIsbn());
        return repo.save(existing);
    }

    public void delete(Integer id) {
        repo.deleteById(id);
    }
}
