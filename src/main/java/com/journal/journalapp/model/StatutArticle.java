package com.journal.journalapp.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "statut_article")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class StatutArticle {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, name = "date_statut")
    private LocalDateTime dateStatut;

    @ManyToOne
    @JoinColumn(name = "utilisateur_id", nullable = false)
    private Utilisateur utilisateur;

    @ManyToOne
    @JoinColumn(name = "id_1", nullable = false)
    private Statut statut;

    @ManyToOne
    @JoinColumn(name = "id_article_id", nullable = false)
    private Articles article;
}
