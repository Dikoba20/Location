package com.locationapp.dao;

import com.locationapp.entity.Notification;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NotificationDAO {

    private static final String URL  = "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
    private static final String USER = "LOCATION";
    private static final String PASS = "location123";

    public static List<Notification> getNotificationsByUser(int userId) {

        List<Notification> list = new ArrayList<>();

        String sql = """
            SELECT id,
                   user_id,
                   rental_id,
                   message,
                   is_read,
                   TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI') AS created_at
            FROM notifications
            WHERE user_id = ?
            ORDER BY created_at DESC
        """;

        try (Connection conn = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                boolean b = list.add(new Notification(
                    rs.getInt("id"),
                    rs.getInt("user_id"),
                    rs.getObject("rental_id") == null ? null : rs.getInt("rental_id"),
                    rs.getString("message"),
                    rs.getString("is_read"),
                    rs.getString("created_at")
                  
                ));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

	public static void sendMonthReminder(int id, Object tenantId) {
		// TODO Auto-generated method stub
		
	}
}
