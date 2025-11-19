package com.myapp.bookstore.service;

import com.myapp.bookstore.model.Author;
import com.myapp.bookstore.repository.AuthorRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AuthorService {

    private final AuthorRepository repo;

    public AuthorService(AuthorRepository repo) {
        this.repo = repo;
    }

    public List<Author> getAll() {
        return repo.findAll();
    }

    public Author getById(Integer id) {
        return repo.findById(id)
                .orElseThrow(() -> new RuntimeException("Author not found"));
    }

    public Author create(Author author) {
        if (author.getName() == null || author.getName().isBlank()) {
            throw new IllegalArgumentException("Name required");
        }
        return repo.save(author);
    }

    public Author update(Integer id, Author data) {
        Author existing = getById(id);

        existing.setName(data.getName());
        existing.setBirthdate(data.getBirthdate());
        existing.setNationality(data.getNationality());

        return repo.save(existing);
    }

    public void delete(Integer id) {
        repo.deleteById(id);
    }
}
