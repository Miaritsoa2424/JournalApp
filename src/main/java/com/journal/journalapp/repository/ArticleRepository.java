package com.journal.journalapp.repository;

import org.springframework.stereotype.Repository;
import org.springframework.data.jpa.repository.JpaRepository;

import com.journal.journalapp.model.Articles;

@Repository
public interface ArticleRepository extends JpaRepository<Articles, Long> {
    
}
