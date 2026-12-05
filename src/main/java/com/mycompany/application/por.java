/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.application;
import jakarta.persistence.Column; 
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/**
 *
 * @author omark
 */
@Entity
@Table(name= "por")
public class por {
     @Id
    @GeneratedValue(strategy=GenerationType.IDENTITY)
    private Long id;
     
     int salary;
     @Column(nullable=false,unique=true,length=50)
     String name2;
}
