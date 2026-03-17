package com.lostfound.dao;

import com.lostfound.model.Item;
import com.lostfound.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ItemDAO {

    public boolean addItem(Item item) {
        boolean rowInserted = false;

        String sql = "INSERT INTO items (user_id, item_name, description, category, type, location, item_date, image_path, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, item.getUserId());
            ps.setString(2, item.getItemName());
            ps.setString(3, item.getDescription());
            ps.setString(4, item.getCategory());
            ps.setString(5, item.getType());
            ps.setString(6, item.getLocation());
            ps.setString(7, item.getItemDate());
            ps.setString(8, item.getImagePath());
            ps.setString(9, item.getStatus());

            rowInserted = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rowInserted;
    }

    public List<Item> searchItems(String keyword, String category, String location, String type) {
        List<Item> itemList = new ArrayList<>();

        String sql = "SELECT * FROM items WHERE "
                + "(? IS NULL OR ? = '' OR item_name LIKE ?) AND "
                + "(? IS NULL OR ? = '' OR category = ?) AND "
                + "(? IS NULL OR ? = '' OR location LIKE ?) AND "
                + "(? IS NULL OR ? = '' OR type = ?) "
                + "ORDER BY item_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, keyword);
            ps.setString(2, keyword);
            ps.setString(3, "%" + keyword + "%");

            ps.setString(4, category);
            ps.setString(5, category);
            ps.setString(6, category);

            ps.setString(7, location);
            ps.setString(8, location);
            ps.setString(9, "%" + location + "%");

            ps.setString(10, type);
            ps.setString(11, type);
            ps.setString(12, type);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Item item = new Item();
                item.setItemId(rs.getInt("item_id"));
                item.setUserId(rs.getInt("user_id"));
                item.setItemName(rs.getString("item_name"));
                item.setDescription(rs.getString("description"));
                item.setCategory(rs.getString("category"));
                item.setType(rs.getString("type"));
                item.setLocation(rs.getString("location"));
                item.setItemDate(rs.getString("item_date"));
                item.setImagePath(rs.getString("image_path"));
                item.setStatus(rs.getString("status"));

                itemList.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return itemList;
    }

    public List<Item> getItemsByUserId(int userId) {
        List<Item> itemList = new ArrayList<>();

        String sql = "SELECT * FROM items WHERE user_id = ? ORDER BY item_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Item item = new Item();
                item.setItemId(rs.getInt("item_id"));
                item.setUserId(rs.getInt("user_id"));
                item.setItemName(rs.getString("item_name"));
                item.setDescription(rs.getString("description"));
                item.setCategory(rs.getString("category"));
                item.setType(rs.getString("type"));
                item.setLocation(rs.getString("location"));
                item.setItemDate(rs.getString("item_date"));
                item.setImagePath(rs.getString("image_path"));
                item.setStatus(rs.getString("status"));

                itemList.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return itemList;
    }

    public boolean updateItemStatus(int itemId, String status) {
        boolean updated = false;

        String sql = "UPDATE items SET status = ? WHERE item_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, itemId);

            updated = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return updated;
    }

    public Item getItemById(int itemId) {
        Item item = null;

        String sql = "SELECT * FROM items WHERE item_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, itemId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                item = new Item();
                item.setItemId(rs.getInt("item_id"));
                item.setUserId(rs.getInt("user_id"));
                item.setItemName(rs.getString("item_name"));
                item.setDescription(rs.getString("description"));
                item.setCategory(rs.getString("category"));
                item.setType(rs.getString("type"));
                item.setLocation(rs.getString("location"));
                item.setItemDate(rs.getString("item_date"));
                item.setImagePath(rs.getString("image_path"));
                item.setStatus(rs.getString("status"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return item;
    }

    public boolean updateItem(Item item) {
        boolean updated = false;

        String sql = "UPDATE items SET item_name = ?, description = ?, category = ?, location = ?, item_date = ? WHERE item_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, item.getItemName());
            ps.setString(2, item.getDescription());
            ps.setString(3, item.getCategory());
            ps.setString(4, item.getLocation());
            ps.setString(5, item.getItemDate());
            ps.setInt(6, item.getItemId());

            updated = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return updated;
    }

    public boolean deleteItem(int itemId) {
        boolean deleted = false;

        String sql = "DELETE FROM items WHERE item_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, itemId);
            deleted = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return deleted;
    }

    public List<Item> getAllItems() {
        List<Item> itemList = new ArrayList<>();

        String sql = "SELECT * FROM items ORDER BY item_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Item item = new Item();
                item.setItemId(rs.getInt("item_id"));
                item.setUserId(rs.getInt("user_id"));
                item.setItemName(rs.getString("item_name"));
                item.setDescription(rs.getString("description"));
                item.setCategory(rs.getString("category"));
                item.setType(rs.getString("type"));
                item.setLocation(rs.getString("location"));
                item.setItemDate(rs.getString("item_date"));
                item.setImagePath(rs.getString("image_path"));
                item.setStatus(rs.getString("status"));

                itemList.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return itemList;
    }
}