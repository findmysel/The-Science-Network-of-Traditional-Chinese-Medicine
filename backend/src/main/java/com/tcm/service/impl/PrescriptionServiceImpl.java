package com.tcm.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.tcm.entity.Prescription;
import com.tcm.mapper.PrescriptionMapper;
import com.tcm.service.PrescriptionService;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

/**
 * 方剂Service实现类
 */
@Service
public class PrescriptionServiceImpl extends ServiceImpl<PrescriptionMapper, Prescription> implements PrescriptionService {

    @Override
    public Page<Prescription> getPrescriptionList(int page, int size, String keyword, String category) {
        Page<Prescription> prescriptionPage = new Page<>(page, size);
        QueryWrapper<Prescription> wrapper = new QueryWrapper<>();

        // 关键字搜索
        if (StringUtils.hasText(keyword)) {
            wrapper.and(w -> w.like("name", keyword).or().like("pinyin", keyword));
        }

        // 分类筛选
        if (StringUtils.hasText(category)) {
            wrapper.eq("category", category);
        }

        // 按创建时间倒序
        wrapper.orderByDesc("create_time");

        return this.page(prescriptionPage, wrapper);
    }

    @Override
    public Prescription getPrescriptionDetail(Integer prescriptionId) {
        Prescription prescription = this.getById(prescriptionId);
        if (prescription == null) {
            throw new RuntimeException("方剂不存在");
        }
        return prescription;
    }
}
