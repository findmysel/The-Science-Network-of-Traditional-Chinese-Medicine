package com.tcm.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.tcm.common.Result;
import com.tcm.entity.Article;
import com.tcm.service.ArticleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 文章Controller
 */
@RestController
@RequestMapping("/article")
public class ArticleController {

    @Autowired
    private ArticleService articleService;

    /**
     * 分页查询文章列表
     */
    @GetMapping("/list")
    public Result<Page<Article>> getArticleList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) String type,
            @RequestParam(required = false) String keyword) {
        try {
            Page<Article> articlePage = articleService.getArticleList(page, size, type, keyword);
            return Result.success(articlePage);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 查询文章详情
     */
    @GetMapping("/{id}")
    public Result<Article> getArticleDetail(@PathVariable Integer id) {
        try {
            Article article = articleService.getArticleDetail(id);
            return Result.success(article);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
