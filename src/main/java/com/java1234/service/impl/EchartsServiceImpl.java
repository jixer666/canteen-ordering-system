package com.java1234.service.impl;


import com.baomidou.mybatisplus.core.toolkit.ObjectUtils;
import com.java1234.echarts.Biscuits;
import com.java1234.echarts.Pillar;
import com.java1234.entity.Category;
import com.java1234.entity.Table;
import com.java1234.mapper.*;
import com.java1234.service.EchartsService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.util.*;

@Service
public class EchartsServiceImpl implements EchartsService {

    @Resource
    private DishMapper dishMapper;

    @Resource
    private OrderMapper orderMapper;

    @Resource
    private OrderDetailMapper orderDetailMapper;

    @Resource
    private TableMapper tableMapper;

    @Resource
    private CategoryMapper categoryMapper;


    @Override
    public Map<String, Object> getAllData() {

        Map<String, Object> map = new HashMap<>();
        // 计算全部的数量

        Integer count1 = categoryMapper.selectCount(null);
        Integer count2 = tableMapper.selectCount(null);
        Integer count3 = dishMapper.selectCount(null);



        //获取当前日期
        LocalDate nowDate = LocalDate.now();
        //设置零点
        Date beginTime = Date.from(LocalDateTime.of(nowDate, LocalTime.MIN).atZone(ZoneId.systemDefault()).toInstant());

        //将时间进行格式化
        //设置当天的结束时间
        Date endTime = Date.from(LocalDateTime.of(nowDate, LocalTime.MAX).atZone(ZoneId.systemDefault()).toInstant());



        Double count4 = orderMapper.selectTodayMoney(beginTime,endTime);
        if(ObjectUtils.isEmpty(count4)){
            count4 = 0.0;
        }
        map.put("count1", count1);
        map.put("count2", count2);
        map.put("count3", count3);
        map.put("count4", count4);


        // 计算饼图
        //  热门菜品
        List<Biscuits> table1 = orderDetailMapper.getTable1();
        // 菜品种类数量
        List<Biscuits> table2 = dishMapper.getTable2();
        map.put("table1", table1);
        map.put("table2", table2);




        // 就餐人
        List<Biscuits> table3 = orderDetailMapper.getTable3();
        Pillar pillar3 = Pillar.covertToP(table3);


        // 计算柱状图
        // 30天的销售额
        List<Biscuits> table4 = orderMapper.getTable4();
        Pillar pillar4 = Pillar.covertToP(table4);

        map.put("table3", pillar3);
        map.put("table4", pillar4);

        return map;
    }
}
