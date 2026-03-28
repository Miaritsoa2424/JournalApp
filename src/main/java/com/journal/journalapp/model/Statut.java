package com.journal.journalapp.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.util.List;

@Entity
@Table(name = "statut")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Statut {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 50)
    private String nom;

    @Column(nullable = false)
    private Integer rang;

    @Column(nullable = false, name = "role_min")
    private Integer roleMin;

    @OneToMany(mappedBy = "statut", cascade = CascadeType.ALL)
    private List<StatutArticle> statutArticles;
}
