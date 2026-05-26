package com.tcm.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.tcm.entity.Article;
import com.tcm.mapper.ArticleMapper;
import com.tcm.service.ArticleService;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

/**
 * 文章Service实现类
 */
@Service
public class ArticleServiceImpl extends ServiceImpl<ArticleMapper, Article> implements ArticleService {

    @Override
    public Page<Article> getArticleList(int page, int size, String type, String keyword) {
        Page<Article> articlePage = new Page<>(page, size);
        QueryWrapper<Article> wrapper = new QueryWrapper<>();

        // 只查询已发布的文章
        wrapper.eq("status", 1);

        // 类型筛选
        if (StringUtils.hasText(type)) {
            wrapper.eq("type", type);
        }

        // 关键字搜索
        if (StringUtils.hasText(keyword)) {
            wrapper.and(w -> w.like("title", keyword).or().like("content", keyword));
        }

        // 按发布时间倒序
        wrapper.orderByDesc("publish_time");

        return this.page(articlePage, wrapper);
    }

    @Override
    public Article getArticleDetail(Integer articleId) {
        Article article = this.getById(articleId);
        if (article == null || article.getStatus() == 0) {
            throw new RuntimeException("文章不存在或已下架");
        }

        // 增加浏览量
        incrementViews(articleId);

        return article;
    }

    @Override
    public void incrementViews(Integer articleId) {
        Article article = this.getById(articleId);
        if (article != null) {
            article.setViews(article.getViews() + 1);
            this.updateById(article);
        }
    }
}
