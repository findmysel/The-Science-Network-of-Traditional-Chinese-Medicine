package com.tcm.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.tcm.entity.TestResult;

import java.util.List;
import java.util.Map;

/**
 * 测试结果Service接口
 */
public interface TestResultService extends IService<TestResult> {

    /**
     * 提交体质测试结果
     */
    TestResult submitTestResult(Integer userId, Map<String, Object> answers);

    /**
     * 查询用户的测试历史
     */
    List<TestResult> getUserTestHistory(Integer userId);

    /**
     * 根据ID查询测试结果详情
     */
    TestResult getTestResultDetail(Integer resultId);
}
