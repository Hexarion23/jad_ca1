package com.silvercare.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class ApplicationDao {

	public boolean registerUser(String fullName, String email, String passwordHash, String phone, String address) {
		boolean result = false;
		String sql = "INSERT INTO customers (full_name, email, password_hash, phone, address, registration_date, is_active) VALUES (?, ?, ?, ?, ?, NOW(), 1)";

		try (Connection con = DBConnection.getConnectionToDatabase();
				PreparedStatement pst = con.prepareStatement(sql)) {

			pst.setString(1, fullName);
			pst.setString(2, email);
			pst.setString(3, passwordHash);
			pst.setString(4, phone);
			pst.setString(5, address);

			int count = pst.executeUpdate();
			result = count > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return result;
	}

	public boolean isEmailRegistered(String email) {
		boolean exists = false;
		String sql = "SELECT customer_id FROM customers WHERE email = ?";

		try (Connection con = DBConnection.getConnectionToDatabase();
				PreparedStatement pst = con.prepareStatement(sql)) {

			pst.setString(1, email);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				exists = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return exists;
	}
}
