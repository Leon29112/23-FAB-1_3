package ru.labs.netapps.util;

import ru.labs.netapps.model.Variant;

public class VariantUtil {
    
    public static Variant fromCode(String code) {
        if (code == null || code.isBlank()) {
            code = "0000";
        }
        
        String digits = code.replaceAll("\\D", "");
        if (digits.isEmpty()) {
            digits = "0";
        }
        
        int last2 = 0;
        if (digits.length() >= 2) {
            last2 = Integer.parseInt(digits.substring(digits.length() - 2));
        } else {
            last2 = Integer.parseInt(digits);
        }
        
        String last4;
        if (digits.length() >= 4) {
            last4 = digits.substring(digits.length() - 4);
        } else {
            last4 = String.format("%4s", digits).replace(' ', '0');
        }
        
        int sum = 0;
        for (char c : digits.toCharArray()) {
            sum += Character.getNumericValue(c);
        }
        
        int seed = Integer.parseInt(last4);
        
        return new Variant(code, digits, last2, last4, sum, seed);
    }
}