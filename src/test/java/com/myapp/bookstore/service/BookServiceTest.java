package com.myapp.bookstore.service;

import com.myapp.bookstore.model.Author;
import com.myapp.bookstore.model.Book;
import com.myapp.bookstore.model.Category;
import com.myapp.bookstore.repository.BookRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDate;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class BookServiceTest {

    @Mock
    private BookRepository repo;

    @InjectMocks
    private BookService service;

    @Test
    void testCreateBookSuccess() {
        Book book = new Book();
        book.setTitle("Test Book");
        book.setAuthor(new Author());
        book.setCategory(new Category());
        book.setPublished_date(LocalDate.now());
        book.setIsbn("123");

        when(repo.save(book)).thenReturn(book);

        Book saved = service.create(book);

        assertEquals("Test Book", saved.getTitle());
        verify(repo).save(book);
    }

    @Test
    void testCreateBookMissingTitle() {
        Book book = new Book();
        assertThrows(IllegalArgumentException.class, () -> service.create(book));
        verify(repo, never()).save(any());
    }

    @Test
    void testGetByIdSuccess() {
        Book b = new Book();
        b.setId(1);
        b.setTitle("Found");

        when(repo.findById(1)).thenReturn(Optional.of(b));

        Book result = service.getById(1);

        assertEquals("Found", result.getTitle());
        verify(repo).findById(1);
    }

    @Test
    void testGetByIdNotFound() {
        when(repo.findById(1)).thenReturn(Optional.empty());
        assertThrows(RuntimeException.class, () -> service.getById(1));
    }

    @Test
    void testUpdateBook() {
        Book existing = new Book();
        existing.setId(1);
        existing.setTitle("Old title");

        Book updateData = new Book();
        updateData.setTitle("New title");

        when(repo.findById(1)).thenReturn(Optional.of(existing));
        when(repo.save(existing)).thenReturn(existing);

        Book updated = service.update(1, updateData);

        assertEquals("New title", updated.getTitle());
        verify(repo).save(existing);
    }

    @Test
    void testDeleteBook() {
        service.delete(1);
        verify(repo).deleteById(1);
    }
}
