package com.tcm.controller;

import com.tcm.common.Result;
import com.tcm.entity.TestResult;
import com.tcm.service.TestResultService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * 体质测试Controller
 */
@RestController
@RequestMapping("/test")
public class TestController {

    @Autowired
    private TestResultService testResultService;

    /**
     * 提交测试结果
     */
    @PostMapping("/submit")
    public Result<TestResult> submitTest(@RequestBody Map<String, Object> params) {
        try {
            Integer userId = (Integer) params.get("userId");
            @SuppressWarnings("unchecked")
            Map<String, Object> answers = (Map<String, Object>) params.get("answers");

            if (userId == null || answers == null) {
                return Result.error("参数不完整");
            }

            TestResult testResult = testResultService.submitTestResult(userId, answers);
            return Result.success("测试完成", testResult);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 查询用户测试历史
     */
    @GetMapping("/history/{userId}")
    public Result<List<TestResult>> getUserTestHistory(@PathVariable Integer userId) {
        try {
            List<TestResult> history = testResultService.getUserTestHistory(userId);
            return Result.success(history);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 查询测试结果详情
     */
    @GetMapping("/result/{id}")
    public Result<TestResult> getTestResultDetail(@PathVariable Integer id) {
        try {
            TestResult testResult = testResultService.getTestResultDetail(id);
            return Result.success(testResult);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
