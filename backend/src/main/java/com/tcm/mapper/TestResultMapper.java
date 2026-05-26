package com.tcm.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.tcm.entity.TestResult;
import org.apache.ibatis.annotations.Mapper;

/**
 * 测试结果Mapper接口
 */
@Mapper
public interface TestResultMapper extends BaseMapper<TestResult> {
}
