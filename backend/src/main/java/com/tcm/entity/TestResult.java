package com.tcm.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 测试结果实体类
 */
@Data
@TableName("test_result")
public class TestResult implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 测试结果编号
     */
    @TableId(value = "result_id", type = IdType.AUTO)
    private Integer resultId;

    /**
     * 所属用户
     */
    private Integer userId;

    /**
     * 测试时间
     */
    private LocalDateTime testDate;

    /**
     * 体质类型
     */
    private String constitutionType;

    /**
     * 得分
     */
    private Integer score;

    /**
     * 测试报告内容（JSON格式）
     */
    private String report;

    /**
     * 创建时间
     */
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    /**
     * 逻辑删除：0-未删除，1-已删除
     */
    @TableLogic
    private Integer deleted;
}
