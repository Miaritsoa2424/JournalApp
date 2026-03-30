package com.journal.journalapp.repository;

import com.journal.journalapp.model.Articles;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ArticlesRepository extends JpaRepository<Articles, Long> {
    Optional<Articles> findBySlug(String slug);

    @Query("SELECT a FROM Articles a LEFT JOIN FETCH a.categorie LEFT JOIN FETCH a.auteur WHERE a.datePublication IS NOT NULL ORDER BY a.datePublication DESC")
    List<Articles> findPublishedArticles();

    @Query("SELECT a, COUNT(al.id) as likeCount FROM Articles a " +
           "LEFT JOIN a.articleLikes al " +
           "WHERE a.datePublication IS NOT NULL " +
           "GROUP BY a.id " +
           "ORDER BY likeCount DESC, a.datePublication DESC")
    List<Object[]> findPublishedArticlesWithLikesCount();
}
