package app.DeoImpl;

import app.Deo.HomeDeo;
import app.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class HomeDeoImpl implements HomeDeo {
    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public int saveUser(User user) {
        String sql = "INSERT INTO user_details (userid, username, address, mobno, password, role) VALUES (?, ?, ?, ?, ?, ?)";
        return jdbcTemplate.update(sql, user.getUserId(), user.getUsername(), user.getAddress(), user.getMobno(), user.getPassword(), "USER");
    }

    @Override
    public User getUserById(String userId) {
        String sql = "SELECT userid AS userId, username, address, mobno, password, role FROM user_details WHERE userid = ?";
        try {
            return jdbcTemplate.queryForObject(sql, new BeanPropertyRowMapper<>(User.class), userId);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    @Override
    public int updateUser(User user) {
        String sql = "UPDATE user_details SET username = ?, address = ?, mobno = ? WHERE userid = ?";
        return jdbcTemplate.update(sql, user.getUsername(), user.getAddress(), user.getMobno(), user.getUserId());
    }

    @Override
    public int deleteUser(String userId) {
        String sql = "DELETE FROM user_details WHERE userid = ?";
        return jdbcTemplate.update(sql, userId);
    }

    @Override
    public List<User> getAllUsers() {
        String sql = "SELECT userid AS userId, username, address, mobno, password, role FROM user_details";
        return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(User.class));
    }
}
