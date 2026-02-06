package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.TinTuc;

public class TinTucDAO {
	
	private Connection conn;

    public TinTucDAO(Connection conn) {
        this.conn = conn;
    }

    public List<TinTuc> getAllTinTuc() {
        List<TinTuc> list = new ArrayList<>();

        try {
            String sql = "SELECT MaTin, TieuDe, AnhDaiDien, MoTaNgan FROM TinTuc ORDER BY NgayTao DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                TinTuc t = new TinTuc();
                t.setMaTin(rs.getInt("MaTin"));
                t.setTieuDe(rs.getString("TieuDe"));
                t.setAnhDaiDien(rs.getString("AnhDaiDien"));
                t.setMoTaNgan(rs.getString("MoTaNgan"));

                list.add(t);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public TinTuc getTinTucById(int id) {
        TinTuc t = null;

        try {
            String sql = "SELECT * FROM TinTuc WHERE MaTin = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                t = new TinTuc();
                t.setMaTin(rs.getInt("MaTin"));
                t.setTieuDe(rs.getString("TieuDe"));
                t.setAnhDaiDien(rs.getString("AnhDaiDien"));
                t.setMoTaNgan(rs.getString("MoTaNgan"));
                t.setNoiDung(rs.getString("NoiDung"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return t;
    }

}
