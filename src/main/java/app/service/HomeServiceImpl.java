package app.service;

import app.Deo.HomeDeo;
import app.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class HomeServiceImpl implements HomeService{

    @Autowired
    private HomeDeo homeDeo;

    @Override
    public int saveUser(User user) { return homeDeo.saveUser(user); }
    @Override
    public User getUserById(String userId) { return homeDeo.getUserById(userId); }
    @Override
    public int updateUser(User user) { return homeDeo.updateUser(user); }
    @Override
    public int deleteUser(String userId) { return homeDeo.deleteUser(userId); }
    @Override
    public List<User> getAllUsers() { return homeDeo.getAllUsers(); }
}
