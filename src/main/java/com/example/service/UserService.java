package com.example.service;

import com.example.model.User;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

public interface UserService {
    @Transactional(readOnly = true)
    List<User> getAllUsers();

    @Transactional(readOnly = true)
    User getUserById(Long id);

    @Transactional
    User createUser(User user);

    @Transactional
    User updateUser(User user);

    @Transactional
    void deleteUser(Long id);
}