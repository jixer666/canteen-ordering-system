package com.java1234.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.java1234.echarts.Biscuits;
import com.java1234.entity.Order;
import com.java1234.entity.SalesVolume;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.time.LocalDateTime;
import java.util.Date;
import java.util.List;
import java.util.Map;


@Mapper
public interface OrderMapper extends BaseMapper<Order> {

    /**
     * 根据条件 分页查询
     * @param map
     * @return
     */
    public List<Order> list(Map<String,Object> map);

    /**
     * 根据条件，查询订单总记录数
     * @param map
     * @return
     */
    public Long getTotal(Map<String,Object> map);

    public List<SalesVolume> getSalesVolume();

    @Select(" SELECT SUM(sett_amount) AS value ,DATE_FORMAT(order_time, '%Y-%m-%d') AS name  FROM t_order  WHERE transac_status='success' AND order_receiving='rec_order' GROUP BY name  ORDER BY name DESC LIMIT 0,30")
    List<Biscuits> getTable4();

    @Select(" SELECT sum(a.sett_amount ) from t_order a where a.transac_status='success' AND a.order_receiving='rec_order' and a. order_time BETWEEN #{beginDay} and #{endDay}")
    Double selectTodayMoney(Date beginDay, Date endDay);
}
