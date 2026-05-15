package ru.labs.netapps.model;
//Модель данных(что храним)
public class Variant {
    private String code;
    private String digits;
    private int last2;
    private String last4;
    private int sum;
    private int seed;
    
    public Variant(String code, String digits, int last2, String last4, int sum, int seed) {
        this.code = code;
        this.digits = digits;
        this.last2 = last2;
        this.last4 = last4;
        this.sum = sum;
        this.seed = seed;
    }
    
    public String getCode() {
        return code;
    }
    
    public String getDigits() {
        return digits;
    }
    
    public int getLast2() {
        return last2;
    }
    
    public String getLast4() {
        return last4;
    }
    
    public int getSum() {
        return sum;
    }
    
    public int getSeed() {
        return seed;
    }
}