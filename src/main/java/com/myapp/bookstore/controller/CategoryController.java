package com.myapp.bookstore.controller;

import com.myapp.bookstore.model.Category;
import com.myapp.bookstore.service.CategoryService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/categories")
public class CategoryController {

  private final CategoryService categoryService;

  public CategoryController(CategoryService categoryService) {
    this.categoryService = categoryService;
  }

  @GetMapping
  public String listCategories(Model model) {
    model.addAttribute("categories", categoryService.getAll());
    return "categories/list";
  }

  @GetMapping("/create")
  public String showCreateForm(Model model) {
    model.addAttribute("category", new Category());
    return "categories/create";
  }

  @PostMapping("/create")
  public String createCategory(@ModelAttribute Category category) {
    categoryService.create(category);
    return "redirect:/categories";
  }

  @GetMapping("/edit/{id}")
  public String showEditForm(@PathVariable Integer id, Model model) {
    model.addAttribute("category", categoryService.getById(id));
    return "categories/edit";
  }

  @PostMapping("/edit/{id}")
  public String updateCategory(@PathVariable Integer id, @ModelAttribute Category category) {
    categoryService.update(id, category);
    return "redirect:/categories";
  }

  @PostMapping("/delete/{id}")
  public String deleteCategory(@PathVariable Integer id) {
    categoryService.delete(id);
    return "redirect:/categories";
  }
}
