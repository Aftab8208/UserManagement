package app.service;

import app.model.User;

import java.util.List;

public interface HomeService {
    int saveUser(User user);
    User getUserById(String userId);
    int updateUser(User user);
    int deleteUser(String userId);
    List<User> getAllUsers();
}
