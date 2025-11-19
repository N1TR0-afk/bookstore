package com.myapp.bookstore.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "Authors")
public class Author {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(nullable = false, length = 255)
    private String name;

    private LocalDate birthdate;

    @Column(length = 100)
    private String nationality;

}
