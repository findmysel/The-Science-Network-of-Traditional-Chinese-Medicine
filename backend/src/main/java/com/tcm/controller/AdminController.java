package com.tcm.controller;

import com.tcm.common.Result;
import com.tcm.entity.Article;
import com.tcm.entity.Herb;
import com.tcm.entity.Prescription;
import com.tcm.service.ArticleService;
import com.tcm.service.HerbService;
import com.tcm.service.PrescriptionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 后台管理Controller
 */
@RestController
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private HerbService herbService;

    @Autowired
    private PrescriptionService prescriptionService;

    @Autowired
    private ArticleService articleService;

    // ==================== 药材管理 ====================

    /**
     * 添加药材
     */
    @PostMapping("/herb/add")
    public Result<Herb> addHerb(@RequestBody Herb herb) {
        try {
            herbService.save(herb);
            return Result.success("添加成功", herb);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 更新药材
     */
    @PutMapping("/herb/update/{id}")
    public Result<String> updateHerb(@PathVariable Integer id, @RequestBody Herb herb) {
        try {
            herb.setHerbId(id);
            herbService.updateById(herb);
            return Result.success("更新成功");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 删除药材
     */
    @DeleteMapping("/herb/delete/{id}")
    public Result<String> deleteHerb(@PathVariable Integer id) {
        try {
            herbService.removeById(id);
            return Result.success("删除成功");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    // ==================== 方剂管理 ====================

    /**
     * 添加方剂
     */
    @PostMapping("/prescription/add")
    public Result<Prescription> addPrescription(@RequestBody Prescription prescription) {
        try {
            prescriptionService.save(prescription);
            return Result.success("添加成功", prescription);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 更新方剂
     */
    @PutMapping("/prescription/update/{id}")
    public Result<String> updatePrescription(@PathVariable Integer id, @RequestBody Prescription prescription) {
        try {
            prescription.setPrescriptionId(id);
            prescriptionService.updateById(prescription);
            return Result.success("更新成功");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 删除方剂
     */
    @DeleteMapping("/prescription/delete/{id}")
    public Result<String> deletePrescription(@PathVariable Integer id) {
        try {
            prescriptionService.removeById(id);
            return Result.success("删除成功");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    // ==================== 文章管理 ====================

    /**
     * 添加文章
     */
    @PostMapping("/article/add")
    public Result<Article> addArticle(@RequestBody Article article) {
        try {
            articleService.save(article);
            return Result.success("添加成功", article);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 更新文章
     */
    @PutMapping("/article/update/{id}")
    public Result<String> updateArticle(@PathVariable Integer id, @RequestBody Article article) {
        try {
            article.setArticleId(id);
            articleService.updateById(article);
            return Result.success("更新成功");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 删除文章
     */
    @DeleteMapping("/article/delete/{id}")
    public Result<String> deleteArticle(@PathVariable Integer id) {
        try {
            articleService.removeById(id);
            return Result.success("删除成功");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
