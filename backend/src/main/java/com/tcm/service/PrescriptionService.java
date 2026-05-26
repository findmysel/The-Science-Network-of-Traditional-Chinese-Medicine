package com.tcm.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.tcm.entity.Prescription;

/**
 * 方剂Service接口
 */
public interface PrescriptionService extends IService<Prescription> {

    /**
     * 分页查询方剂列表
     */
    Page<Prescription> getPrescriptionList(int page, int size, String keyword, String category);

    /**
     * 根据ID查询方剂详情
     */
    Prescription getPrescriptionDetail(Integer prescriptionId);
}
