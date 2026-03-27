package com.java1234.controller;

import com.java1234.entity.Activity;
import com.java1234.entity.Comment;
import com.java1234.entity.R;
import com.java1234.service.CommentService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


@RestController
@RequestMapping("/comment")
public class CommentController {


    @Resource
    private CommentService commentService;

    @RequestMapping("/listAll")
    public R listAll() {
        List<Comment> list = commentService.list();
        Map<String, Object> resultMap = new HashMap<>();
        resultMap.put("list", list);
        return R.ok(resultMap);
    }

    @PostMapping("/create")
    public R save(@RequestBody Comment comment) {
        comment.setCreateTime(new Date());
        commentService.save(comment);
        return R.ok();
    }

    @GetMapping("/delete")
    public R delete(Integer id) {
        commentService.removeById(id);
        return R.ok();
    }


}
