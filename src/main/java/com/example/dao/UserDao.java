package com.example.dao;

import com.example.model.User;
import java.util.List;
import java.util.Optional;

public interface UserDao {
    List<User> findAll();
    Optional<User> findById(Long id);  // Используем Optional для безопасности
    User save(User user);             // Возвращает сохраненную сущность
    void deleteById(Long id);         // Более точное именование
    long count();
}