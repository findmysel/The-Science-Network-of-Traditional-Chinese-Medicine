package com.tcm.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.tcm.entity.Article;

/**
 * 文章Service接口
 */
public interface ArticleService extends IService<Article> {

    /**
     * 分页查询文章列表
     */
    Page<Article> getArticleList(int page, int size, String type, String keyword);

    /**
     * 查询文章详情（增加浏览量）
     */
    Article getArticleDetail(Integer articleId);

    /**
     * 增加浏览量
     */
    void incrementViews(Integer articleId);
}
