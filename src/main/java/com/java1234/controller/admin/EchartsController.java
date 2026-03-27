package com.java1234.controller.admin;

import com.java1234.entity.R;
import com.java1234.service.EchartsService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.util.Map;

@RestController()
@RequestMapping("/echarts")
public class EchartsController {

    @Resource
    private EchartsService echartsService;


    @GetMapping
    public R getAllData(){
        return
                R.ok(echartsService.getAllData());
    }

}
