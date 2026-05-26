package com.tcm.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.tcm.common.Result;
import com.tcm.entity.Prescription;
import com.tcm.service.PrescriptionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 方剂Controller
 */
@RestController
@RequestMapping("/prescription")
public class PrescriptionController {

    @Autowired
    private PrescriptionService prescriptionService;

    /**
     * 分页查询方剂列表
     */
    @GetMapping("/list")
    public Result<Page<Prescription>> getPrescriptionList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String category) {
        try {
            Page<Prescription> prescriptionPage = prescriptionService.getPrescriptionList(page, size, keyword, category);
            return Result.success(prescriptionPage);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 查询方剂详情
     */
    @GetMapping("/{id}")
    public Result<Prescription> getPrescriptionDetail(@PathVariable Integer id) {
        try {
            Prescription prescription = prescriptionService.getPrescriptionDetail(id);
            return Result.success(prescription);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
