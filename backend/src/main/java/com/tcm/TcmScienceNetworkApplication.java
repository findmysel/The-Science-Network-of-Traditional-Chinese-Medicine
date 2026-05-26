package com.tcm;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 中医文化科普网络系统 - 主应用类
 *
 * @author TCM Team
 * @version 1.0.0
 */
@SpringBootApplication
@MapperScan("com.tcm.mapper")
public class TcmScienceNetworkApplication {

    public static void main(String[] args) {
        SpringApplication.run(TcmScienceNetworkApplication.class, args);
        System.out.println("\n========================================");
        System.out.println("中医文化科普网络系统启动成功！");
        System.out.println("访问地址: http://localhost:8080/api");
        System.out.println("========================================\n");
    }
}
