/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelos;

/**
 *
 * @author brian
 */
public class User {
    String Name;
    String Lastname;
    
    public String getName(){ return Name; }
    
    public String getLastname(){ return Lastname; }
    
    public User(String Name, String Lastname){
        this.Name = Name;
        this.Lastname = Lastname;
    }
    
}
