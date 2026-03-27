package com.java1234.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.java1234.entity.Activity;
import com.java1234.entity.Comment;
import com.java1234.mapper.ActivityMapper;
import com.java1234.mapper.CommentMapper;
import com.java1234.service.ActivityService;
import com.java1234.service.CommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class CommentServiceImpl extends ServiceImpl<CommentMapper, Comment>  implements CommentService {


}
