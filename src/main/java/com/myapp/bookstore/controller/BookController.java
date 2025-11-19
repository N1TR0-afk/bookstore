package com.myapp.bookstore.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.myapp.bookstore.model.Book;
import com.myapp.bookstore.service.AuthorService;
import com.myapp.bookstore.service.BookService;
import com.myapp.bookstore.service.CategoryService;

@Controller
@RequestMapping("/books")
public class BookController {

  private final BookService bookService;
  private final AuthorService authorService;
  private final CategoryService categoryService;

  public BookController(BookService bookService, AuthorService authorService, CategoryService categoryService) {
    this.bookService = bookService;
    this.authorService = authorService;
    this.categoryService = categoryService;
  }

  @GetMapping
  public String listBooks(Model model) {
    model.addAttribute("books", bookService.getAll());
    return "books/list";
  }

  @GetMapping("/create")
  public String showCreateForm(Model model) {
    model.addAttribute("book", new Book());
    model.addAttribute("authors", authorService.getAll());
    model.addAttribute("categories", categoryService.getAll());
    return "books/create";
  }

  @PostMapping("/create")
  public String createBook(@ModelAttribute Book book) {
    bookService.create(book);
    return "redirect:/books";
  }

  @GetMapping("/edit/{id}")
  public String showEditForm(@PathVariable Integer id, Model model) {
    model.addAttribute("book", bookService.getById(id));
    model.addAttribute("authors", authorService.getAll());
    model.addAttribute("categories", categoryService.getAll());
    return "books/edit";
  }

  @PostMapping("/edit/{id}")
  public String updateBook(@PathVariable Integer id, @ModelAttribute Book book) {
    bookService.update(id, book);
    return "redirect:/books";
  }

  @PostMapping("/delete/{id}")
  public String deleteBook(@PathVariable Integer id) {
    bookService.delete(id);
    return "redirect:/books";
  }
}
