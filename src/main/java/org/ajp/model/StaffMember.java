package org.ajp.model;


import jakarta.persistence.*;

@Entity
@Table(name = "staff")
public class StaffMember {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true)
    private String name;

    @Column(nullable = false)
    private Byte permissions;

    public enum PermissionType {
        NONE    ((byte) 0),
        READ    ((byte) (1 << 1)),
        RECEIVE ((byte) (1 << 2)),
        GIVE    ((byte) (1 << 3)),
        RESERVE ((byte) (1 << 4));

        private final byte value;
        PermissionType(byte _value) {
            this.value = _value;
        }
        public byte getValue() {
            return value;
        }
    }

    public StaffMember() {}

    public StaffMember(String _name) {
        this.name = _name;
        this.permissions = 0;
    }
    public StaffMember(String _name, Byte _permissions) {
        this.name = _name;
        this.permissions = _permissions;
    }

    //Getters and setters

    public Long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public void setName(String _name) {
        this.name = _name;
    }

    public Byte getPermissions() {
        return permissions;
    }

    public void setPermissions(Byte permissions) {
        this.permissions = permissions;
    }


}
