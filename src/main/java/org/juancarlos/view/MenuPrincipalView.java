/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.juancarlos.view;

import java.util.List;
import java.util.Scanner;
import org.juancarlos.model.Pelicula;

/**
 *
 * @author estra
 */
public class MenuPrincipalView {
     
    private final Scanner leer = new Scanner(System.in);
    
    
    public int mostrarMenu(){
        System.out.println("\n--- Cine Click ---");
        System.out.println("1. Mostrar lista de peliculas");
        System.out.println("2. Buscar una pelicula");
        System.out.println("3. Agregar una nueva pelicula");
        System.out.println("4. Actualizar una pelicula");
        System.out.println("5. Eliminar una pelicula");
        System.out.println("0. Salir del Menu");
        System.out.println("Seleccione una opción: ");
        return Integer.parseInt(leer.nextLine());
    }
    
    // List = Vector de Objetos
    public void mostrarPeliculas(List<Pelicula> peliculas){
        System.out.println("\n+++ LISTA DE PELICULAS +++");
        // FOR EACH = ciclo para vectores de objetos
        for (Pelicula obj : peliculas) {
            mostrarMensaje(obj.getTitulo()+ " "+ obj.getFechaEstreno()+" "+obj.getClasificacionEdad() + "\n");
        }
    }
    
    public void mostrarPelicula(Pelicula pelicula){
        if(pelicula != null){
            mostrarMensaje(pelicula.getTitulo()+ " "+ pelicula.getFechaEstreno()+" "+pelicula.getClasificacionEdad() + "\n");
        }else{
            mostrarMensaje("Pelicula no encontrada");
        }
    }
    
    public void guardaPelicula(boolean respuesta){
        if(respuesta){
            mostrarMensaje("Pelicula guardada exitosamente");
        }else{
            mostrarMensaje("Pelicula no pudo ser guardada");
        }
       
    }
    
    
     public void actualizarPelicula(boolean respuesta){
        if(respuesta){
            mostrarMensaje("Pelicula actualizada exitosamente");
        }else{
            mostrarMensaje("Pelicula no pudo ser actualizada");
        }
       
    }
     
     
     public void eliminarPelicula(boolean respuesta){
        if(respuesta){
            mostrarMensaje("Pelicula eliminada exitosamente");
        }else{
            mostrarMensaje("Pelicula no pudo ser eliminada");
        }
       
    }
    
    
    
    
    
    public void mostrarMensaje(String mensaje){
        System.out.println(mensaje);
    }
    
    public int solicitarID(){
        return Integer.parseInt(leer.nextLine());
    }
    
    
    public String solicitarTitulo(){
        return leer.nextLine();
    }
    
    public String solicitarFecha(){
        return leer.nextLine();
    }
    
    public int solicitarClasificacionEdad(){
        return Integer.parseInt(leer.nextLine());
    }
            

}
