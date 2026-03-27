package com.java1234.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.java1234.entity.Category;
import com.java1234.entity.Table;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;
import java.util.Map;


@Mapper
public interface CategoryMapper extends BaseMapper<Category> {


    List<Table> list(Map<String, Object> map);

    Long getTotal(Map<String, Object> map);

    Category findById(Integer id);
}
