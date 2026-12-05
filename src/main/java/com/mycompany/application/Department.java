package com.mycompany.application;

import jakarta.persistence.*;
@Entity
@Table(name= "dept")
public class Department{
    @Id
    @GeneratedValue(strategy=GenerationType.IDENTITY)
    private Long id;
    String name;
    int depno;
    public  void setname(String name,int depno){
    this.depno=depno;
    this.name=name;
    }

}