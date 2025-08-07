package com.net.bean;

public class PaymentBean {
    private String cardHolderName;
    private String pnrNumber;
    private String ticketNumber;
    
    // Getters and Setters
    public String getCardHolderName() {
        return cardHolderName;
    }
    public void setCardHolderName(String cardHolderName) {
        this.cardHolderName = cardHolderName;
    }
    public String getPnrNumber() {
        return pnrNumber;
    }
    public void setPnrNumber(String pnrNumber) {
        this.pnrNumber = pnrNumber;
    }
    public String getTicketNumber() {
        return ticketNumber;
    }
    public void setTicketNumber(String ticketNumber) {
        this.ticketNumber = ticketNumber;
    }
}