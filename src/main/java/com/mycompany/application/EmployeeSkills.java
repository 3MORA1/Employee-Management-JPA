/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.application;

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
@Table(name= "empskillo")
public class EmployeeSkills {
    @Id
    @GeneratedValue(strategy=GenerationType.IDENTITY)
    private Long id;
    String emp_skill_name;
    int skill_level;
      public  void set_emp_skill( String emp_skill_name, int skill_level){
    this.emp_skill_name=emp_skill_name;
    this.skill_level=skill_level;
}}

