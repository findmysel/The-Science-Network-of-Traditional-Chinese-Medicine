package com.tcm.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.tcm.entity.Herb;
import com.tcm.mapper.HerbMapper;
import com.tcm.service.HerbService;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

/**
 * 药材Service实现类
 */
@Service
public class HerbServiceImpl extends ServiceImpl<HerbMapper, Herb> implements HerbService {

    @Override
    public Page<Herb> getHerbList(int page, int size, String keyword, String category) {
        Page<Herb> herbPage = new Page<>(page, size);
        QueryWrapper<Herb> wrapper = new QueryWrapper<>();

        // 关键字搜索（名称或拼音）
        if (StringUtils.hasText(keyword)) {
            wrapper.and(w -> w.like("name", keyword).or().like("pinyin", keyword));
        }

        // 分类筛选
        if (StringUtils.hasText(category)) {
            wrapper.eq("category", category);
        }

        // 按创建时间倒序
        wrapper.orderByDesc("create_time");

        return this.page(herbPage, wrapper);
    }

    @Override
    public Herb getHerbDetail(Integer herbId) {
        Herb herb = this.getById(herbId);
        if (herb == null) {
            throw new RuntimeException("药材不存在");
        }
        return herb;
    }
}
