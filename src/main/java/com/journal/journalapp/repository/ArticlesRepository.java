package com.journal.journalapp.repository;

import com.journal.journalapp.model.Articles;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface ArticlesRepository extends JpaRepository<Articles, Long> {
    Optional<Articles> findBySlug(String slug);
}
