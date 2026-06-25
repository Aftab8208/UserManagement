package app.Deo;

import app.model.User;

import java.util.List;

public interface HomeDeo {

    int saveUser(User user);
    User getUserById(String userId);
    int updateUser(User user);
    int deleteUser(String userId);
    List<User> getAllUsers();
}
