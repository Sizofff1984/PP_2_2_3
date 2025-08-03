package com.example.service;

import com.example.model.User;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

public interface UserService {
    List<User> getAllUsers();
    User getUserById(Long id);
    User createUser(User user);  // Возвращает созданного пользователя
    User updateUser(User user);  // Возвращает обновленного пользователя
    void deleteUser(Long id);

    @Transactional(readOnly = true)
    long getNextAvailableId();

    @Transactional
    void renumberUserIds();
}