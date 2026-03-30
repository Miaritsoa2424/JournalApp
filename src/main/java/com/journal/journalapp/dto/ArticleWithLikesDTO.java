package com.journal.journalapp.dto;

import com.journal.journalapp.model.Articles;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ArticleWithLikesDTO {
    private Articles article;
    private Long likesCount;
}
