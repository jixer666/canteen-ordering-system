package com.java1234.controller;

import com.java1234.entity.*;
import com.java1234.service.ActivityService;
import com.java1234.service.IDishService;
import com.java1234.util.DateUtil;
import org.apache.commons.io.FileUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/activity")
public class ActivityController {


    @Autowired
    private ActivityService activityService;


    /**
     * 分页显示
     *
     * @param pageBean
     * @return
     */
    @RequestMapping("/list")
    public R list(@RequestBody PageBean pageBean) {

        Map<String, Object> map = new HashMap<>();
        map.put("start", pageBean.getStart());
        map.put("pageSize", pageBean.getPageSize());
        List<Activity> list = activityService.list(map);
        Long total = activityService.getTotal(map);
        Map<String, Object> resultMap = new HashMap<>();
        resultMap.put("dishList", list);
        resultMap.put("total", total);
        return R.ok(resultMap);
    }


    @RequestMapping("/listAll")
    public R listAll() {
        List<Activity> list = activityService.list();
        Map<String, Object> resultMap = new HashMap<>();
        resultMap.put("list", list);
        return R.ok(resultMap);
    }

    @PostMapping("/save")
    public R save(@RequestBody Activity activity) {
        activity.setCreateTime(new Date());
        activityService.save(activity);

        return R.ok();
    }

    /**
     * 删除
     *
     * @param id
     * @return
     */
    @GetMapping("/delete")
    public R delete(Integer id) {
        activityService.removeById(id);
        return R.ok();
    }


    @PostMapping("/update")
    public R updateOnSale(@RequestBody Activity activity) {
        Activity d = activityService.getById(activity.getId());

        activityService.updateById(d);


        return R.ok();
    }

}
