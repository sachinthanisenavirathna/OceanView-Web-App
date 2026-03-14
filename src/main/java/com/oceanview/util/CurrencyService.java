package com.oceanview.util;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;

public class CurrencyService {
    
    // This method consumes a public Web Service (REST API)
    public static double getLiveUSDtoLKR() {
        try {
            // 1. Connect to a free public exchange rate web service
            URL url = new URL("https://open.er-api.com/v6/latest/USD");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");

            // 2. Read the response from the internet
            BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            String inputLine;
            StringBuilder content = new StringBuilder();
            while ((inputLine = in.readLine()) != null) {
                content.append(inputLine);
            }
            in.close();
            conn.disconnect();

            // 3. Extract the LKR rate from the data
            String json = content.toString();
            String searchString = "\"LKR\":";
            int index = json.indexOf(searchString);
            
            if (index != -1) {
                int startIndex = index + searchString.length();
                int endIndex = json.indexOf(",", startIndex);
                String rateStr = json.substring(startIndex, endIndex).trim();
                return Double.parseDouble(rateStr); // Returns the live rate!
            }
            
        } catch (Exception e) {
            System.out.println("Web Service Error: " + e.getMessage());
        }
        
        // Fallback rate just in case you lose internet connection during the presentation
        return 315.50; 
    }
}