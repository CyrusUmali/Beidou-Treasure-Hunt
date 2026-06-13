package com.pirate_treasure.model;

public class Location {

    private final String key;
    private final String name;
    private final String image;
    private final String description;
    private final int minCoins;
    private final int maxCoins; 

    private final String buttonText;

    public Location(String key, String name, String image, String description,
            int minCoins, int maxCoins, String buttonText) {
        this.key = key;
        this.name = name;
        this.image = image;
        this.description = description;
        this.minCoins = minCoins;
        this.maxCoins = maxCoins; 
        this.buttonText = buttonText;
    }

    public String getKey() {
        return key;
    }

    public String getName() {
        return name;
    }

    public String getImage() {
        return image;
    }

    public String getDescription() {
        return description;
    }

    public int getMinCoins() {
        return minCoins;
    }

    public int getMaxCoins() {
        return maxCoins;
    }
 
    public String getButtonText() {
        return buttonText;
    }
    
    public String getRewardRange() {
        return minCoins + " to " + maxCoins;
    }
}