package com.lostfound.model;

public class Claim {
    private int claimId;
    private int itemId;
    private int claimantId;
    private String claimMessage;
    private String proofDetails;
    private String status;

    public Claim() {
    }

    public Claim(int itemId, int claimantId, String claimMessage, String proofDetails, String status) {
        this.itemId = itemId;
        this.claimantId = claimantId;
        this.claimMessage = claimMessage;
        this.proofDetails = proofDetails;
        this.status = status;
    }

    public int getClaimId() {
        return claimId;
    }

    public void setClaimId(int claimId) {
        this.claimId = claimId;
    }

    public int getItemId() {
        return itemId;
    }

    public void setItemId(int itemId) {
        this.itemId = itemId;
    }

    public int getClaimantId() {
        return claimantId;
    }

    public void setClaimantId(int claimantId) {
        this.claimantId = claimantId;
    }

    public String getClaimMessage() {
        return claimMessage;
    }

    public void setClaimMessage(String claimMessage) {
        this.claimMessage = claimMessage;
    }

    public String getProofDetails() {
        return proofDetails;
    }

    public void setProofDetails(String proofDetails) {
        this.proofDetails = proofDetails;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}