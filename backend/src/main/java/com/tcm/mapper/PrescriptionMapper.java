package com.tcm.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.tcm.entity.Prescription;
import org.apache.ibatis.annotations.Mapper;

/**
 * 方剂Mapper接口
 */
@Mapper
public interface PrescriptionMapper extends BaseMapper<Prescription> {
}
