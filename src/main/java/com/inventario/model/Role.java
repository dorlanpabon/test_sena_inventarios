package com.inventario.model;

public class Role {
    private int id;
    private RoleType nombre;

    public Role() {
    }

    public Role(int id, RoleType nombre) {
        this.id = id;
        this.nombre = nombre;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public RoleType getNombre() {
        return nombre;
    }

    public void setNombre(RoleType nombre) {
        this.nombre = nombre;
    }

    public String getCodigo() {
        return nombre == null ? "" : nombre.name();
    }
}
