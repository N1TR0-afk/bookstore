package com.myapp.bookstore.service;

import com.myapp.bookstore.model.Author;
import com.myapp.bookstore.repository.AuthorRepository;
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
class AuthorServiceTest {

    @Mock
    private AuthorRepository repo;

    @InjectMocks
    private AuthorService service;

    @Test
    void testCreateAuthorSuccess() {
        Author a = new Author();
        a.setName("John Doe");

        when(repo.save(a)).thenReturn(a);

        Author saved = service.create(a);
        assertEquals("John Doe", saved.getName());
        verify(repo).save(a);
    }

    @Test
    void testCreateAuthorMissingName() {
        Author a = new Author();
        assertThrows(IllegalArgumentException.class, () -> service.create(a));
        verify(repo, never()).save(any());
    }

    @Test
    void testGetAuthorByIdSuccess() {
        Author a = new Author();
        a.setId(1);
        a.setName("Test");

        when(repo.findById(1)).thenReturn(Optional.of(a));

        Author result = service.getById(1);
        assertEquals("Test", result.getName());
        verify(repo).findById(1);
    }

    @Test
    void testGetAuthorByIdNotFound() {
        when(repo.findById(1)).thenReturn(Optional.empty());
        assertThrows(RuntimeException.class, () -> service.getById(1));
    }

    @Test
    void testUpdateAuthor() {
        Author existing = new Author();
        existing.setId(1);
        existing.setName("Old");

        Author data = new Author();
        data.setName("New");
        data.setBirthdate(LocalDate.now());
        data.setNationality("USA");

        when(repo.findById(1)).thenReturn(Optional.of(existing));
        when(repo.save(existing)).thenReturn(existing);

        Author updated = service.update(1, data);

        assertEquals("New", updated.getName());
        assertEquals(data.getBirthdate(), updated.getBirthdate());
        assertEquals("USA", updated.getNationality());
        verify(repo).save(existing);
    }

    @Test
    void testDeleteAuthor() {
        service.delete(1);
        verify(repo).deleteById(1);
    }
}
