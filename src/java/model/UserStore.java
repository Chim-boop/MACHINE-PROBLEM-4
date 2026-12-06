package MP4.model;

import java.util.HashMap;
import java.util.Map;

/** Hardcoded demo accounts (username -> {password, role}). */
public class UserStore {

    private static final Map<String, String[]> USERS = new HashMap<>();

    static {
        USERS.put("customer", new String[]{"1234", "Customer"});
        USERS.put("admin",    new String[]{"1234", "Admin"});
    }

    /** Returns the role if credentials are valid, otherwise null. */
    public static String authenticate(String username, String password) {
        if (username == null || password == null) return null;
        String[] record = USERS.get(username.trim().toLowerCase());
        if (record != null && record[0].equals(password)) {
            return record[1];
        }
        return null;
    }
}
