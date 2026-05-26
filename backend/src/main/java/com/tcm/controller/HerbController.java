package com.tcm.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.tcm.common.Result;
import com.tcm.entity.Herb;
import com.tcm.service.HerbService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 药材Controller
 */
@RestController
@RequestMapping("/herb")
public class HerbController {

    @Autowired
    private HerbService herbService;

    /**
     * 分页查询药材列表
     */
    @GetMapping("/list")
    public Result<Page<Herb>> getHerbList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String category) {
        try {
            Page<Herb> herbPage = herbService.getHerbList(page, size, keyword, category);
            return Result.success(herbPage);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 查询药材详情
     */
    @GetMapping("/{id}")
    public Result<Herb> getHerbDetail(@PathVariable Integer id) {
        try {
            Herb herb = herbService.getHerbDetail(id);
            return Result.success(herb);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
