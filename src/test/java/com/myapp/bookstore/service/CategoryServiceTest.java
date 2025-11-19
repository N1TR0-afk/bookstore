package com.myapp.bookstore.service;

import com.myapp.bookstore.model.Category;
import com.myapp.bookstore.repository.CategoryRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class CategoryServiceTest {

    @Mock
    private CategoryRepository repo;

    @InjectMocks
    private CategoryService service;

    @Test
    void testCreateCategorySuccess() {
        Category c = new Category();
        c.setName("Fiction");

        when(repo.save(c)).thenReturn(c);

        Category saved = service.create(c);
        assertEquals("Fiction", saved.getName());
        verify(repo).save(c);
    }

    @Test
    void testCreateCategoryMissingName() {
        Category c = new Category();
        assertThrows(IllegalArgumentException.class, () -> service.create(c));
        verify(repo, never()).save(any());
    }

    @Test
    void testGetCategoryByIdSuccess() {
        Category c = new Category();
        c.setId(1);
        c.setName("Drama");

        when(repo.findById(1)).thenReturn(Optional.of(c));

        Category result = service.getById(1);
        assertEquals("Drama", result.getName());
        verify(repo).findById(1);
    }

    @Test
    void testGetCategoryByIdNotFound() {
        when(repo.findById(1)).thenReturn(Optional.empty());
        assertThrows(RuntimeException.class, () -> service.getById(1));
    }

    @Test
    void testUpdateCategory() {
        Category existing = new Category();
        existing.setId(1);
        existing.setName("Old");

        Category data = new Category();
        data.setName("New");

        when(repo.findById(1)).thenReturn(Optional.of(existing));
        when(repo.save(existing)).thenReturn(existing);

        Category updated = service.update(1, data);

        assertEquals("New", updated.getName());
        verify(repo).save(existing);
    }

    @Test
    void testDeleteCategory() {
        service.delete(1);
        verify(repo).deleteById(1);
    }
}
