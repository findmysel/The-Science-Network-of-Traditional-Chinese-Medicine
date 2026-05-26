package com.tcm.service.impl;

import cn.hutool.json.JSONUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.tcm.entity.TestResult;
import com.tcm.mapper.TestResultMapper;
import com.tcm.service.TestResultService;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 测试结果Service实现类
 */
@Service
public class TestResultServiceImpl extends ServiceImpl<TestResultMapper, TestResult> implements TestResultService {

    @Override
    public TestResult submitTestResult(Integer userId, Map<String, Object> answers) {
        // 计算体质类型（简化版，实际应根据答题情况判断）
        String constitutionType = calculateConstitutionType(answers);
        int score = calculateScore(answers);

        // 创建测试结果
        TestResult testResult = new TestResult();
        testResult.setUserId(userId);
        testResult.setTestDate(LocalDateTime.now());
        testResult.setConstitutionType(constitutionType);
        testResult.setScore(score);

        // 生成报告（JSON格式）
        Map<String, Object> report = generateReport(constitutionType, score, answers);
        testResult.setReport(JSONUtil.toJsonStr(report));

        // 保存到数据库
        this.save(testResult);

        return testResult;
    }

    @Override
    public List<TestResult> getUserTestHistory(Integer userId) {
        QueryWrapper<TestResult> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", userId);
        wrapper.orderByDesc("test_date");
        return this.list(wrapper);
    }

    @Override
    public TestResult getTestResultDetail(Integer resultId) {
        TestResult testResult = this.getById(resultId);
        if (testResult == null) {
            throw new RuntimeException("测试结果不存在");
        }
        return testResult;
    }

    /**
     * 计算体质类型（简化版）
     */
    private String calculateConstitutionType(Map<String, Object> answers) {
        // 简化的体质判断逻辑
        // 实际项目中应根据中医体质判定标准进行复杂计算
        int score = calculateScore(answers);

        if (score >= 80) {
            return "平和质";
        } else if (score >= 60) {
            return "气虚质";
        } else if (score >= 40) {
            return "阳虚质";
        } else {
            return "阴虚质";
        }
    }

    /**
     * 计算得分
     */
    private int calculateScore(Map<String, Object> answers) {
        // 简化的计分逻辑
        int totalScore = 0;
        for (Object value : answers.values()) {
            if (value instanceof Number) {
                totalScore += ((Number) value).intValue();
            }
        }
        // 假设10道题，每题10分
        return Math.min(totalScore, 100);
    }

    /**
     * 生成测试报告
     */
    private Map<String, Object> generateReport(String constitutionType, int score, Map<String, Object> answers) {
        Map<String, Object> report = new HashMap<>();
        report.put("constitutionType", constitutionType);
        report.put("score", score);
        report.put("testDate", LocalDateTime.now());
        report.put("answers", answers);

        // 添加建议
        report.put("suggestions", getConstitutionSuggestions(constitutionType));

        return report;
    }

    /**
     * 获取不同体质的养生建议
     */
    private Map<String, Object> getConstitutionSuggestions(String constitutionType) {
        Map<String, Object> suggestions = new HashMap<>();

        switch (constitutionType) {
            case "平和质":
                suggestions.put("diet", "饮食有节，营养均衡");
                suggestions.put("exercise", "适度运动，动静结合");
                suggestions.put("emotion", "保持心情舒畅");
                break;
            case "气虚质":
                suggestions.put("diet", "多食补气食物，如人参、黄芪、山药等");
                suggestions.put("exercise", "避免过度劳累，适当进行有氧运动");
                suggestions.put("emotion", "避免过度思虑");
                break;
            case "阳虚质":
                suggestions.put("diet", "多食温阳食物，如羊肉、生姜、韭菜等");
                suggestions.put("exercise", "多做户外运动，晒太阳");
                suggestions.put("emotion", "保持积极乐观");
                break;
            case "阴虚质":
                suggestions.put("diet", "多食滋阴食物，如银耳、百合、枸杞等");
                suggestions.put("exercise", "避免剧烈运动，适宜太极拳、瑜伽");
                suggestions.put("emotion", "保持心态平和");
                break;
            default:
                suggestions.put("diet", "饮食有节");
                suggestions.put("exercise", "适度运动");
                suggestions.put("emotion", "保持良好心态");
        }

        return suggestions;
    }
}
