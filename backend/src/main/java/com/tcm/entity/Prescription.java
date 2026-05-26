package com.tcm.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 方剂实体类
 */
@Data
@TableName("prescription")
public class Prescription implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 方剂编号
     */
    @TableId(value = "prescription_id", type = IdType.AUTO)
    private Integer prescriptionId;

    /**
     * 方剂名称
     */
    private String name;

    /**
     * 拼音
     */
    private String pinyin;

    /**
     * 分类
     */
    private String category;

    /**
     * 方剂功效
     */
    private String effect;

    /**
     * 组成
     */
    private String composition;

    /**
     * 用法
     */
    @TableField(value = "`usage`")
    private String usage;

    /**
     * 主治
     */
    private String indications;

    /**
     * 禁忌
     */
    @TableField(value = "`contraindication`")
    private String contraindication;

    /**
     * 出处
     */
    private String source;

    /**
     * 详细描述
     */
    private String description;

    /**
     * 创建时间
     */
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    /**
     * 更新时间
     */
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;

    /**
     * 逻辑删除：0-未删除，1-已删除
     */
    @TableLogic
    private Integer deleted;
}
