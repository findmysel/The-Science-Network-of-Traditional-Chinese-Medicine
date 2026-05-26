package com.tcm.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.tcm.entity.Herb;
import org.apache.ibatis.annotations.Mapper;

/**
 * 药材Mapper接口
 */
@Mapper
public interface HerbMapper extends BaseMapper<Herb> {
}
