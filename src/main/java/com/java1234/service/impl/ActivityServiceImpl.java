package com.java1234.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.java1234.entity.Activity;

import com.java1234.entity.Dish;
import com.java1234.mapper.ActivityMapper;
import com.java1234.mapper.DishMapper;
import com.java1234.service.ActivityService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service("ActivityService")
public class ActivityServiceImpl extends ServiceImpl<ActivityMapper, Activity>  implements ActivityService {


    @Autowired
    private ActivityMapper activityMapper;


    @Override
    public List<Activity> list(Map<String, Object> map) {


        return activityMapper.list(map);
    }

    @Override
    public Long getTotal(Map<String, Object> map) {
        return activityMapper.getTotal(map);
    }
}
