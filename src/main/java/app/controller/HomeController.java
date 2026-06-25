package app.controller;

import app.model.User;
import app.service.HomeService;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class HomeController {
    @Autowired
    private HomeService homeService;

    @RequestMapping(value = {"/", "/home"}, method = RequestMethod.GET)
    public ModelAndView getHome() {
        return new ModelAndView("home");
    }

    @RequestMapping(value = "/about", method = RequestMethod.GET)
    public ModelAndView getAbout() {
        return new ModelAndView("about");
    }

    @RequestMapping(value = "/help", method = RequestMethod.GET)
    public ModelAndView getHelp() {
        return new ModelAndView("help");
    }

    @RequestMapping(value = "/register", method = RequestMethod.GET)
    public ModelAndView getRegister() {
        return new ModelAndView("register");
    }

    @RequestMapping(value = "/saveUser", method = RequestMethod.POST)
    public ModelAndView saveUser(@ModelAttribute User user) {
        ModelAndView m = new ModelAndView("register");
        user.setRole("USER"); // Secures the application against manual form injection

        try {
            int result = homeService.saveUser(user);
            if (result > 0) {
                m.addObject("successMessage", "Registration complete! You can now log in using your User ID.");
            } else {
                m.addObject("errorMessage", "Failed to save profile. Please review input constraints.");
            }
        } catch (DataAccessException ex) {
            // FIXED: Gracefully intercepts duplicate primary key errors to prevent 500 crashes
            m.addObject("errorMessage", "Failed to save data. The User ID might already be taken.");
        }
        return m;
    }

    @RequestMapping(value = "/login", method = RequestMethod.POST)
    public ModelAndView handleLogin(@RequestParam String userId, @RequestParam String password, HttpSession session) {
        User user = homeService.getUserById(userId);
        if (user != null && user.getPassword().equals(password)) {
            session.setAttribute("loggedInUser", user);
            session.setAttribute("userRole", user.getRole());
            return new ModelAndView("redirect:/dashboard");
        }
        ModelAndView m = new ModelAndView("home");
        m.addObject("loginError", "Invalid authentication details.");
        return m;
    }

    @RequestMapping("/logout")
    public String handleLogout(HttpSession session) {
        session.invalidate();
        return "redirect:/home";
    }

    @RequestMapping("/dashboard")
    public ModelAndView getDashboard(HttpSession session) {
        User activeUser = (User) session.getAttribute("loggedInUser");
        if (activeUser == null) return new ModelAndView("redirect:/home");

        ModelAndView m = new ModelAndView("dashboard");
        // ADMIN profiles see the full registry, while USER profiles see their data block
        if ("ADMIN".equals(session.getAttribute("userRole"))) {
            m.addObject("allUsers", homeService.getAllUsers());
        }
        return m;
    }

    @RequestMapping(value = "/searchForUpdate", method = RequestMethod.GET)
    public ModelAndView searchForUpdate(@RequestParam String searchId, HttpSession session) {
        User activeUser = (User) session.getAttribute("loggedInUser");
        String role = (String) session.getAttribute("userRole");
        if (activeUser == null) return new ModelAndView("redirect:/home");

        // ENFORCED: Rejects access if non-admin queries another user's profile ID
        if (!"ADMIN".equals(role) && !activeUser.getUserId().equals(searchId)) {
            return new ModelAndView("redirect:/dashboard");
        }

        ModelAndView m = new ModelAndView("updateUser");
        m.addObject("targetUser", homeService.getUserById(searchId));
        return m;
    }

    @RequestMapping(value = "/executeUpdate", method = RequestMethod.POST)
    public ModelAndView executeUpdate(@ModelAttribute User user, HttpSession session) {
        User activeUser = (User) session.getAttribute("loggedInUser");
        String role = (String) session.getAttribute("userRole");
        if (activeUser == null) return new ModelAndView("redirect:/home");

        // ENFORCED: Rejects target parameter mutation unless active profile is an ADMIN or matching USER
        if (!"ADMIN".equals(role) && !activeUser.getUserId().equals(user.getUserId())) {
            return new ModelAndView("redirect:/dashboard");
        }

        homeService.updateUser(user);
        // Sync state changes back to active user context if they modified their own profile details
        if (activeUser.getUserId().equals(user.getUserId())) {
            session.setAttribute("loggedInUser", homeService.getUserById(user.getUserId()));
        }
        return new ModelAndView("redirect:/dashboard");
    }

    @RequestMapping(value = "/executeDelete", method = RequestMethod.POST)
    public ModelAndView executeDelete(@RequestParam String userId, HttpSession session) {
        User activeUser = (User) session.getAttribute("loggedInUser");
        String role = (String) session.getAttribute("userRole");
        if (activeUser == null) return new ModelAndView("redirect:/home");

        // ENFORCED: Restricts entry execution targets from manipulating cross-account drop metrics
        if (!"ADMIN".equals(role) && !activeUser.getUserId().equals(userId)) {
            return new ModelAndView("redirect:/dashboard");
        }

        homeService.deleteUser(userId);
        // Automatically kill application state session context if user registers self-deletion
        if (activeUser.getUserId().equals(userId)) {
            session.invalidate();
            return new ModelAndView("redirect:/home");
        }
        return new ModelAndView("redirect:/dashboard");
    }
}
