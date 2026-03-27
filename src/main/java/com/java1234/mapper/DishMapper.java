package com.java1234.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.java1234.echarts.Biscuits;
import com.java1234.entity.Dish;
import com.java1234.entity.Table;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

@Mapper
public interface DishMapper extends BaseMapper<Dish> {


    List<Dish> list(Map<String, Object> map);

    Long getTotal(Map<String, Object> map);

    @Select("SELECT a.count as value,a.label as  name from t_category a ")
    List<Biscuits> getTable2();
}
