package com.example.usermanagement.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.usermanagement.entity.User;

public interface UserService extends IService<User> {
    User login(String username, String password);
    Page<User> getUserPage(int page, int size, String keyword);
}
