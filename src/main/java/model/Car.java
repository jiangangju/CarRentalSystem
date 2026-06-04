package model;

import java.math.BigDecimal;
import java.util.Date;

public class Car {
    private int carId;
    private String carNumber;
    private String brand;
    private String model;
    private String type;
    private String color;
    private BigDecimal pricePerDay;
    private String status;
    private String description;
    private String imageUrl;
    private Date createTime;

    // 构造方法
    public Car() {}

    public Car(String carNumber, String brand, String model, String type, String color,
               BigDecimal pricePerDay, String status, String description) {
        this.carNumber = carNumber;
        this.brand = brand;
        this.model = model;
        this.type = type;
        this.color = color;
        this.pricePerDay = pricePerDay;
        this.status = status;
        this.description = description;
    }

    // Getter和Setter方法
    public int getCarId() { return carId; }
    public void setCarId(int carId) { this.carId = carId; }

    public String getCarNumber() { return carNumber; }
    public void setCarNumber(String carNumber) { this.carNumber = carNumber; }

    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }

    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getColor() { return color; }
    public void setColor(String color) { this.color = color; }

    public BigDecimal getPricePerDay() { return pricePerDay; }
    public void setPricePerDay(BigDecimal pricePerDay) { this.pricePerDay = pricePerDay; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }
}