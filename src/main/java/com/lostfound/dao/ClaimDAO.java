package com.lostfound.dao;

import com.lostfound.model.Claim;
import com.lostfound.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ClaimDAO {

    public boolean addClaim(Claim claim) {
        boolean rowInserted = false;

        String sql = "INSERT INTO claims (item_id, claimant_id, claim_message, proof_details, status) VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, claim.getItemId());
            ps.setInt(2, claim.getClaimantId());
            ps.setString(3, claim.getClaimMessage());
            ps.setString(4, claim.getProofDetails());
            ps.setString(5, claim.getStatus());

            rowInserted = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rowInserted;
    }

    public List<Claim> getAllClaims() {
        List<Claim> claimList = new ArrayList<>();

        String sql = "SELECT * FROM claims ORDER BY claim_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Claim claim = new Claim();
                claim.setClaimId(rs.getInt("claim_id"));
                claim.setItemId(rs.getInt("item_id"));
                claim.setClaimantId(rs.getInt("claimant_id"));
                claim.setClaimMessage(rs.getString("claim_message"));
                claim.setProofDetails(rs.getString("proof_details"));
                claim.setStatus(rs.getString("status"));

                claimList.add(claim);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return claimList;
    }

    public boolean updateClaimStatus(int claimId, String status) {
        boolean updated = false;

        String sql = "UPDATE claims SET status = ? WHERE claim_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, claimId);

            updated = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return updated;
    }
}