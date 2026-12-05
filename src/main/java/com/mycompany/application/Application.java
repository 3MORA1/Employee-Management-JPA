package com.mycompany.application;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
public class Application {
    public static void main(String[] args) {
        System.out.println("Hello World! we are creating tables in db");
        EntityManagerFactory emf=Persistence.createEntityManagerFactory("testo");
       
        insertemp(emf,"Omar Magdy",5000,"omarkaramallah",2,"git hub",5);
        insertemp(emf,"Ahmed Mohamed ",6000,"ahmed_mo",1,"fast writing",1);
        insertemp(emf,"Ali Ahmed ",10000,"lol",3,"java programming",2);
        insertemp(emf,"Sara Hassan ",10000,"sara_hssona",4,"Data analysis",3);
        insertemp(emf,"Mona Ibrahim",12000,"mona_ibo",5,"sql",4);
       
       
        insertdept(emf,"Human resources",6);  
        insertdept(emf," Information Technology",1); 
        insertdept(emf,"Finance",2); 
        insertdept(emf,"Marketing",3); 
        insertdept(emf,"Sales",4);        
        insertdept(emf,"Call Center",5);

        
        
       insert_skill(emf,"fast writing");
    insert_skill(emf,"git hub");
    insert_skill(emf,"java programming");
   insert_skill(emf,"Data analysis");
    insert_skill(emf,"Spring boot");
    insert_skill(emf,"sql");
insert_skill(emf,"time management");
    insert_skill(emf,"communication skill");
   insert_skill(emf,"problem solving");
        emf.close();
    }
    public static void insert_skill(EntityManagerFactory emf,String skillname){
    EntityManager emskil=emf.createEntityManager();
    try{
        emskil.getTransaction().begin();
    Skills skill=new Skills();
   skill.set_skill(skillname);
    emskil.persist(skill);
    emskil.getTransaction().commit();
    }
    catch(Exception e){
    if(emskil.getTransaction().isActive())
    {
    emskil.getTransaction().rollback();}
        }
    finally{
    emskil.close();
            }

    }
    
    
    
    public static void  insertemp(EntityManagerFactory emf,String emp_name,int emp_salary,String profile_name,int profnum,String emp_skill_name,int skill_level){
    EntityManager ememp=emf.createEntityManager();

try{
    ememp.getTransaction().begin();
    Employee employee=new Employee();
        Employee emp=new Employee();
    emp.set_emp_info(emp_name, emp_salary);
    EmployeeProfile eprof=new EmployeeProfile();
    eprof.setname_profil(profile_name, profnum);
    EmployeeSkills empskil=new EmployeeSkills();
    empskil.set_emp_skill(emp_skill_name, skill_level);
ememp.persist(emp);
ememp.persist(eprof);
ememp.persist(empskil);
ememp.getTransaction().commit();
}
catch(Exception e){
    if(ememp.getTransaction().isActive()){
    ememp.getTransaction().rollback();}

}
finally{
ememp.close();
}
    
    
    
    }
    
    public static void insertdept(EntityManagerFactory emf,String deptname,int deptno){
EntityManager emdep=emf.createEntityManager();
try {
    //start transaction
emdep.getTransaction().begin();
Department d=new Department();
d.setname(deptname,deptno);
//save changes
emdep.persist(d);
//comitt change
emdep.getTransaction().commit();
System.out.println("dept inserted successfully"+deptname);

}
catch(Exception e){
if(emdep.getTransaction().isActive()){
emdep.getTransaction().rollback();
}}
    finally{
        //close connection
        emdep.close();
}


    }




}
    
    

