package com.myapp.bookstore.controller;

import com.myapp.bookstore.model.Author;
import com.myapp.bookstore.service.AuthorService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/authors")
public class AuthorController {

  private final AuthorService authorService;

  public AuthorController(AuthorService authorService) {
    this.authorService = authorService;
  }

  @GetMapping
  public String listAuthors(Model model) {
    model.addAttribute("authors", authorService.getAll());
    return "authors/list";
  }

  @GetMapping("/create")
  public String showCreateForm(Model model) {
    model.addAttribute("author", new Author());
    return "authors/create";
  }

  @PostMapping("/create")
  public String createAuthor(@ModelAttribute Author author) {
    authorService.create(author);
    return "redirect:/authors";
  }

  @GetMapping("/edit/{id}")
  public String showEditForm(@PathVariable Integer id, Model model) {
    model.addAttribute("author", authorService.getById(id));
    return "authors/edit";
  }

  @PostMapping("/edit/{id}")
  public String updateAuthor(@PathVariable Integer id, @ModelAttribute Author author) {
    authorService.update(id, author);
    return "redirect:/authors";
  }

  @PostMapping("/delete/{id}")
  public String deleteAuthor(@PathVariable Integer id) {
    authorService.delete(id);
    return "redirect:/authors";
  }
}
