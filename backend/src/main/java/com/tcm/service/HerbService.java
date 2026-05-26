package com.tcm.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.tcm.entity.Herb;

/**
 * 药材Service接口
 */
public interface HerbService extends IService<Herb> {

    /**
     * 分页查询药材列表
     */
    Page<Herb> getHerbList(int page, int size, String keyword, String category);

    /**
     * 根据ID查询药材详情
     */
    Herb getHerbDetail(Integer herbId);
}
