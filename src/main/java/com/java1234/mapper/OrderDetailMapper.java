package com.java1234.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.java1234.echarts.Biscuits;
import com.java1234.entity.OrderDetail;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface OrderDetailMapper extends BaseMapper<OrderDetail> {


    @Select("SELECT count(b.quantity) as value,b.name from t_order_detail b where b.mId in ( SELECT a.id from t_order a where  a.transac_status='success' AND a.order_receiving='rec_order') group by b.name")
    List<Biscuits> getTable1();

    @Select("SELECT SUM(number_of_diners) AS value ,DATE_FORMAT(order_time, '%Y-%m-%d') AS name  FROM t_order  WHERE transac_status='success' AND order_receiving='rec_order' GROUP BY name  ORDER BY name DESC LIMIT 0,30")
    List<Biscuits> getTable3();
}
