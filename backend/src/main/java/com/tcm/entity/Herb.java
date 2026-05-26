package com.tcm.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 药材实体类
 */
@Data
@TableName("herb")
public class Herb implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 药材编号
     */
    @TableId(value = "herb_id", type = IdType.AUTO)
    private Integer herbId;

    /**
     * 药材名称
     */
    private String name;

    /**
     * 拼音
     */
    private String pinyin;

    /**
     * 拉丁名
     */
    private String latinName;

    /**
     * 分类
     */
    private String category;

    /**
     * 药材功效
     */
    private String effect;

    /**
     * 用法用量
     */
    @TableField(value = "`usage`")
    private String usage;

    /**
     * 禁忌
     */
    @TableField(value = "`contraindication`")
    private String contraindication;

    /**
     * 药材图片路径
     */
    private String image;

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
