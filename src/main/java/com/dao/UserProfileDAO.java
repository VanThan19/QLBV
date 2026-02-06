package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.entity.UserProfile;

public class UserProfileDAO {
	private Connection conn;

	public UserProfileDAO(Connection conn) {
		this.conn = conn;
	}

	public boolean profileExists(int userId) {
		try {
			String sql = "SELECT Id FROM UserProfile WHERE UserId=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, userId);
			return ps.executeQuery().next();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean insertProfile(UserProfile p) {
		try {
			String sql = """
					    INSERT INTO UserProfile (UserId, Gender, Dob, Phone, Address, InsuranceNumber)
					    VALUES (?, ?, ?, ?, ?, ?)
					""";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, p.getUserId());
			ps.setString(2, p.getGender());
			if (p.getDob() != null)
			    ps.setDate(3, new java.sql.Date(p.getDob().getTime()));
			else
			    ps.setNull(3, java.sql.Types.DATE);
			ps.setString(4, p.getPhone());
			ps.setString(5, p.getAddress());
			ps.setString(6, p.getInsuranceNumber());
			return ps.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean updateProfile(UserProfile p) {
		try {
			String sql = """
					    UPDATE UserProfile
					    SET Gender=?, Dob=?, Phone=?, Address=?, InsuranceNumber=?
					    WHERE UserId=?
					""";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, p.getGender());
			if (p.getDob() != null)
				ps.setDate(2, new java.sql.Date(p.getDob().getTime()));
			else
				ps.setNull(2, java.sql.Types.DATE);
			ps.setString(3, p.getPhone());
			ps.setString(4, p.getAddress());
			ps.setString(5, p.getInsuranceNumber());
			ps.setInt(6, p.getUserId());
			return ps.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean updateAvatar(int userId, String avatar) {
		try {
			String sql = "UPDATE UserProfile SET Avatar=? WHERE UserId=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, avatar);
			ps.setInt(2, userId);
			return ps.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public UserProfile getProfileByUserId(int userId) {
		UserProfile p = null;
		try {
			String sql = "SELECT * FROM UserProfile WHERE UserId=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, userId);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				p = new UserProfile();
				p.setUserId(userId);
				p.setGender(rs.getString("Gender"));
				p.setDob(rs.getDate("Dob"));
				p.setPhone(rs.getString("Phone"));
				p.setAddress(rs.getString("Address"));
				p.setInsuranceNumber(rs.getString("InsuranceNumber"));
				p.setAvatar(rs.getString("Avatar"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return p;
	}
}
