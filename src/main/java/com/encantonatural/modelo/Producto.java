package com.encantonatural.modelo;

import java.util.ArrayList;
import java.util.List;

// Basado en tu Diagrama de Clases UML
public class Producto {

    private int id; // Asumiremos un ID para el producto
    private String name;
    private double price;
    private String description;
    private String imageUrl; // Tu UML lo tenía como imageURL
    private String brand;
    private boolean isActive;

    // Constructor vacío (buena práctica)
    public Producto() {
    }

    // Constructor para crear productos fácilmente
    public Producto(int id, String name, double price, String description, String imageUrl, String brand) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.description = description;
        this.imageUrl = imageUrl;
        this.brand = brand;
        this.isActive = true; // Asumimos que está activo
    }

    // --- Getters y Setters ---
    // (Fundamentales para que el JSP pueda leer los datos)

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }

    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }

    // ... (Dentro de la clase Producto.java, después de los getters/setters) ...

    /**
     * SIMULACIÓN DE BASE DE DATOS (DAO)
     * Un método estático para "buscar" un producto por su ID.
     * En un proyecto real, esto haría una consulta SQL.
     * @param id El ID del producto a buscar.
     * @return El objeto Producto encontrado, o null si no existe.
     */
    public static Producto findById(int id) {
        // Recreamos la misma lista que está en CatalogoController
        List<Producto> listaProductos = new ArrayList<>();
        listaProductos.add(new Producto(1, "Facial Cleanser", 16.00, "Limpiador facial profundo.", "imgs/LimpiadorFacial.webp", "Neutrogena"));
        listaProductos.add(new Producto(2, "Hydration Cream", 24.00, "Crema hidratante en gel.", "imgs/GelHidratante.webp", "Nivea"));
        listaProductos.add(new Producto(3, "Vitamin C Serum", 25.00, "Serum anti-manchas.", "imgs/VitaminaC.webp", "Garnier"));

        // Buscamos el producto en la lista
        for (Producto p : listaProductos) {
            if (p.getId() == id) {
                return p; // Lo encontramos
            }
        }
        return null; // No se encontró
    }
}