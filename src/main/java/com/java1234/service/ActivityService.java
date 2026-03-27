package com.java1234.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.java1234.entity.Activity;
import com.java1234.entity.Admin;
import com.java1234.entity.Dish;

import java.util.List;
import java.util.Map;

public interface ActivityService extends IService<Activity> {
    public List<Activity> list(Map<String,Object> map);
    Long getTotal(Map<String, Object> map);
}
